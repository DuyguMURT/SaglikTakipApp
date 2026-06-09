//
//  WaterView.swift
//  SaglikTakip
//
//  Created by Duygu Murt on 1.06.2026.
//

import SwiftUI
import SwiftData

struct WaterView: View {
    
    // SwiftData kayıt işlemleri için context
    @Environment(\.modelContext) private var context
    
    // Günlük su miktarı
    @State private var waterCount = 0
    
    // Ruh hali seçimi
    @State private var mood = "Mutlu"
    
    // Günlük hedef miktarı
    let dailyGoal = 8
    
    var body: some View {
        
        VStack(spacing: 25) {
            
            // Sayfa başlığı
            Text("Su Takibi")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            // Su ikonu
            Image(systemName: "drop.fill")
                .font(.system(size: 70))
                .foregroundColor(.blue)
            
            // Güncel su miktarı
            Text("\(waterCount) Bardak")
                .font(.system(size: 40))
                .fontWeight(.bold)
            
            
          
            // İlerleme çubuğu
            ProgressView(
                value: min(Double(waterCount), Double(dailyGoal)),
                total: Double(dailyGoal)
            )
            .padding(.horizontal)
            
            // Günlük hedef bilgisi
            Text("Günlük Hedef: \(dailyGoal) Bardak")
                .foregroundColor(.gray)
            
            // Hedef tamamlanınca mesaj gösterir
            if waterCount >= dailyGoal {
                
                Text("Tebrikler! Günlük hedefe ulaştınız 🎉")
                    .foregroundColor(.green)
                    .fontWeight(.bold)
            }
            
            // Su miktarını artırır
            Button {
                
                waterCount += 1
                
            } label: {
                
                Text("Su Ekle")
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(.blue)
                    .cornerRadius(20)
                    .padding(.horizontal)
            }
            
            
            // Ruh hali seçimi
            Picker("Ruh Hali", selection: $mood) {
                
                Text("Mutlu").tag("Mutlu")
                Text("Yorgun").tag("Yorgun")
                Text("Enerjik").tag("Enerjik")
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)
            
            
            // Veriyi SwiftData'ya kaydeder
            Button {
                
                let newRecord = HealthRecord(
                    waterAmount: waterCount,
                    mood: mood,
                    date: Date()
                )
                
                context.insert(newRecord)
                
            } label: {
                
                Text("Kaydı Kaydet")
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(.green)
                    .cornerRadius(20)
                    .padding(.horizontal)
            }
            
            Spacer()
        }
        .padding(.top, 50)
    }
}

#Preview {
    WaterView()
}
