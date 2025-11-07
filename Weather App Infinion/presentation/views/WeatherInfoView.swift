//
//  WeatherInfoView.swift
//  Weather App Infinion
//
//  Created by Oladeji Muhammed  on 11/6/25.
//


import SwiftUI

struct WeatherInfoView: View {
    
    @Environment(\.presentationMode) var presentationMode

    let weather: WeatherResponse?
    
    var body: some View {
        VStack(spacing: 20) {
 
            
            Text("Current condition is \(weather?.weather.first?.description.capitalized ?? "")")
                .font(.headline)
            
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
                
                self.presentationMode.wrappedValue.dismiss()
            }
            .padding(.bottom, 30)
            .frame(maxWidth: .infinity)
        }
        .padding()
        .navigationBarTitle("Weather Details for \(weather?.name ?? "")", displayMode: .inline)
        .navigationBarBackButtonHidden(true)
    }
}
