//
//  PostsViewModel.swift
//  Weather App Infinion
//
//  Created by Oladeji Muhammed  on 11/6/25.
//


import Foundation
import Combine


@MainActor
final class WeatherViewModel: ObservableObject {
    
    @Published var weather: WeatherResponse?
    
    @Published var errorMessage: String = ""
    
    @Published var isLoading = false
    @Published var presentWeatherInfoView = false
    @Published var showAlert = false
    
    private let network: NetworkService
    private let apiKey = "3b787c08a237c42ecde69cc62be6fbf2"
    
    init(network: NetworkService = NetworkService(baseURL: "https://api.openweathermap.org/data/2.5")) {
        self.network = network
    }
    
    func fetchWeather(for city: String) async {
        isLoading = true
        errorMessage = ""
        
        do {
          
            let result: WeatherResponse = try await network.request(
                endpoint: "/weather",
                queryItems: [
                    "q": city,
                    "appid": apiKey,
                    "units": "metric"
                ]
            )
                        weather = result
            
            isLoading = false
            presentWeatherInfoView = true
            
        } catch {
            isLoading = false
            presentWeatherInfoView = false
            errorMessage = (error as? NetworkError)?.localizedDescription ?? error.localizedDescription
        }
    }
}
