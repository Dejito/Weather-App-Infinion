//
//  WeatherInfoView.swift
//  Weather App Infinion
//
//  Created by Oladeji Muhammed  on 11/6/25.
//


import SwiftUI

struct WeatherInfoView: View {
    
    let weather: WeatherResponse?
    
    var body: some View {
        VStack(spacing: 20) {
//            Text( ?? "")
//                .font(.title)
//                .fontWeight(.bold)
            
            
            Text("Current condition is \(weather?.weather.first?.description.capitalized ?? "")" ?? "N/A")
                .font(.headline)
//                .foregroundColor(.gray)
            
            VStack(spacing: 10) {
                Text("Temperature: \(Int(weather?.main.temp ?? 0))°C")
                Text("Feels like: \(Int(weather?.main.feelsLike ?? 0))°C")
                Text("Humidity: \(weather?.main.humidity ?? 0)%")
            }
            .font(.headline)
            .padding()
            .background(Color.blue.opacity(0.1))
            .cornerRadius(12)
            .frame(maxWidth: .infinity)

            Spacer()
            
            Button("Back to Home") {
                // Pop to HomeView
            }
//            .buttonStyle(.borderedProminent)
            .padding(.bottom, 30)
            .frame(maxWidth: .infinity)
        }
        .padding()
        .navigationBarTitle("Weather Details for \(weather?.name ?? "")", displayMode: .inline)
        .navigationBarBackButtonHidden(true)
    }
}
