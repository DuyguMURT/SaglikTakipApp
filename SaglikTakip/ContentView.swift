//
//  ContentView.swift
//  SaglikTakip
//
//  Created by Duygu Murt on 1.06.2026.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    // SwiftData kayıtlarını çeker
    @Query(sort: \HealthRecord.date, order: .reverse)
    var records: [HealthRecord]
    
    // Hava durumu bilgileri
    @State private var temperature = 0.0
    @State private var weatherDescription = ""
    
    var body: some View {
        
        NavigationStack {
            
            ZStack {
                
                // Arka plan renk geçişi
                LinearGradient(
                    colors: [.purple.opacity(0.3), .blue.opacity(0.2)],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                VStack(spacing: 25) {
                    
                    // Uygulama başlığı
                    Text("SağlıkTakip")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    // Alt başlık
                    Text("Günlük Sağlık Takibi")
                        .foregroundColor(.gray)
                    
                    
                    // Hava durumu kartı
                    VStack(spacing: 8) {
                        
                        Text("İstanbul")
                            .font(.headline)
                        
                        Text("\(temperature, specifier: "%.1f")°C")
                            .font(.title)
                            .fontWeight(.bold)
                        
                        Text(weatherDescription)
                            .foregroundColor(.gray)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(.white.opacity(0.8))
                    .cornerRadius(20)
                    .padding(.horizontal)
                    
                    
                    // Su takip kartı
                    VStack(spacing: 10) {
                        
                        Image(systemName: "drop.fill")
                            .font(.system(size: 45))
                            .foregroundColor(.blue)
                        
                        Text("Bugünkü Su")
                            .font(.headline)
                        
                        // Son kayıtlı su miktarını gösterir
                        Text(
                            records.first != nil
                            ? "\(records.first!.waterAmount) Bardak"
                            : "0 Bardak"
                        )
                            .font(.title)
                            .fontWeight(.bold)
                        
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(.white.opacity(0.8))
                    .cornerRadius(25)
                    .padding(.horizontal)
                    
                    
                    // Su takibi ekranına geçiş
                    NavigationLink(destination: WaterView()) {
                        
                        Text("Su Takibi")
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.blue)
                            .cornerRadius(15)
                            .padding(.horizontal)
                    }
                    
                    
                    // Kayıtlar ekranına geçiş
                    NavigationLink(destination: RecordsView()) {
                        
                        Text("Kayıtlarım")
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.purple)
                            .cornerRadius(15)
                            .padding(.horizontal)
                    }
                    
                    Spacer()
                }
                .padding(.top, 40)
                
                // API'den hava durumu verisini çeker
                .task {
                    
                    do {
                        
                        let result = try await WeatherService().fetchWeather()
                        
                        temperature = result.main.temp
                        weatherDescription =
                        result.weather.first?.description ?? ""
                        
                    } catch {
                        
                        print("Hava durumu alınamadı")
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
