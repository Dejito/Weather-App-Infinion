//
//  NetworkManager.swift
//  Weather App Infinion
//
//  Created by Oladeji Muhammed  on 11/6/25.
//

import Foundation

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
}

enum NetworkError: Error {
    case invalidURL
    case invalidResponse
    case decodingError
    case serverError(Int)
    case unknown(Error)
}


final class NetworkService {
    
    private let baseURL: String
    private let session: URLSession
    private let enableLogging: Bool
    
    init(baseURL: String, session: URLSession = .shared, enableLogging: Bool = true) {
        self.baseURL = baseURL
        self.session = session
        self.enableLogging = enableLogging
    }
    
    func request<T: Decodable>(
        endpoint: String,
        method: HTTPMethod = .get,
        queryItems: [String: String]? = nil,
        body: Encodable? = nil,
        headers: [String: String]? = nil
    ) async throws -> T {
        
        guard var urlComponents = URLComponents(string: baseURL + endpoint) else {
            throw NetworkError.invalidURL
        }
        
        if let queryItems = queryItems {
            urlComponents.queryItems = queryItems.map {
                URLQueryItem(name: $0.key, value: $0.value)
            }
        }
        
        guard let url = urlComponents.url else {
            throw NetworkError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue
        
        headers?.forEach { key, value in
            request.addValue(value, forHTTPHeaderField: key)
        }
        
        if let body = body {
            request.httpBody = try JSONEncoder().encode(body)
            request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        }
        
        if enableLogging {
            logRequest(request)
        }
        
        let startTime = Date()
        let (data, response) = try await session.data(for: request)
        let duration = Date().timeIntervalSince(startTime)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        if enableLogging {
            logResponse(httpResponse, data: data, duration: duration)
        }
        
        guard 200..<300 ~= httpResponse.statusCode else {
            throw NetworkError.serverError(httpResponse.statusCode)
        }
        
        do {
            let decoded = try JSONDecoder().decode(T.self, from: data)
            return decoded
        } catch {
            if enableLogging {
                print("Decoding Error: \(error.localizedDescription)")
            }
            throw NetworkError.decodingError
        }
    }
    
    // MARK: - Private Logging Helpers
    
    private func logRequest(_ request: URLRequest) {
        print("""
        [NetworkService] REQUEST:
        → URL: \(request.url?.absoluteString ?? "N/A")
        → Method: \(request.httpMethod ?? "N/A")
        → Headers: \(request.allHTTPHeaderFields ?? [:])
        → Body: \(bodyAsString(request.httpBody))
        """)
    }
    
    private func logResponse(_ response: HTTPURLResponse, data: Data, duration: TimeInterval) {
        let responseBody = String(data: data, encoding: .utf8) ?? "N/A"
        print("""
        📬 [NetworkService] RESPONSE:
        ← Status Code: \(response.statusCode)
        ← Duration: \(String(format: "%.2f", duration))s
        ← Body: \(responseBody)
        """)
    }
    
    private func bodyAsString(_ data: Data?) -> String {
        guard let data = data else { return "Empty" }
        return String(data: data, encoding: .utf8) ?? "Invalid JSON"
    }
}
