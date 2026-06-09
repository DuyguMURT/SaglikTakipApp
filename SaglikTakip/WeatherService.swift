//
//  WeatherService.swift
//  SaglikTakip
//
//  Created by Duygu Murt on 1.06.2026.
//

import Foundation

// API'den gelen ana veri modeli
struct WeatherResponse: Codable {
    let main: MainData
    let weather: [WeatherData]
}

// Sıcaklık verisi
struct MainData: Codable {
    let temp: Double
}

// Açıklama verisi
struct WeatherData: Codable {
    let description: String
}

// Hava durumu servisi
class WeatherService {
    
    // API'den hava durumunu çeker
    func fetchWeather() async throws -> WeatherResponse {
        
        let urlString =
        "https://api.openweathermap.org/data/2.5/weather?q=Istanbul&appid=9cd9d6e0ca7de13bfd309d0f8528053b&units=metric&lang=tr"
        
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        // API verisini çeker
        let (data, _) = try await URLSession.shared.data(from: url)
        
        // JSON verisini çözümler
        let result = try JSONDecoder().decode(
            WeatherResponse.self,
            from: data
        )
        
        return result
    }
}
