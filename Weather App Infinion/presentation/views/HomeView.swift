//
//  HomeView.swift
//  Weather App Infinion
//
//  Created by Oladeji Muhammed  on 11/6/25.
//


import SwiftUI

struct HomeView: View {
    
    @StateObject private var viewModel = WeatherViewModel()
    
    @State private var city: String = UserDefaults.standard.string(forKey: "favoriteCity") ?? ""
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 40) {
                Text("🌦️ Check Your Weather")
                    .font(.title)
                    .bold()
                    .padding(.top, 60)
                
                VStack(alignment: .leading) {
                    TextField("Enter city name", text: $city)
                        .padding(.horizontal, 16)
                        .frame(height: 56)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.orange.opacity(0.5), lineWidth: 2)
                                .background(Color.white.cornerRadius(12))
                        )
                        .textInputAutocapitalization(.words)
                        .disableAutocorrection(true)
                    
                    Text("Tap to set as Favorite")
                        .font(.system(size: 12, weight: .semibold))
                        .padding(.top, 6)
                        .onTapGesture {
                            UserDefaults.standard.setValue(city, forKey: "favoriteCity")
                        }
                }
                
                Button(action: {
                    Task {
                        await viewModel.fetchWeather(for: city)
                    }
                }) {
                    Label("Get Weather", systemImage: "cloud.fill")
                        .padding()
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(Color.orange)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                
                if viewModel.isLoading {
                    ProgressView("Fetching weather…")
                        .padding(.top, 20)
                }
                
                Spacer()
            }
            .padding(.horizontal, 24)
            .background(Color(.systemGroupedBackground))
            .navigationDestination(isPresented: $viewModel.presentWeatherInfoView) {
                WeatherInfoView(weather: viewModel.weather)
            }
            .alert(viewModel.errorMessage, isPresented: $viewModel.showAlert) {
                Button("OK", role: .cancel) { viewModel.showAlert = false }
            }
        }
    }
}

