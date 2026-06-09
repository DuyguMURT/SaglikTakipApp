//
//  RecordsView.swift
//  SaglikTakip
//
//  Created by Duygu Murt on 1.06.2026.
//

import SwiftUI
import SwiftData

struct RecordsView: View {
    
    // SwiftData kayıtlarını çeker
    @Query(sort: \HealthRecord.date, order: .reverse)
    var records: [HealthRecord]
    
    // SwiftData context
    @Environment(\.modelContext) private var context
    
    
    // Kayıt silme fonksiyonu
    func deleteRecord(at offsets: IndexSet) {
        
        for index in offsets {
            
            let record = records[index]
            context.delete(record)
        }
    }
    
    var body: some View {
        
        NavigationStack {
            
            VStack {
                
                // Sayfa başlığı
                Text("Kayıtlarım")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.top)
                
                // Eğer kayıt yoksa bilgi mesajı gösterir
                if records.isEmpty {
                    
                    VStack(spacing: 15) {
                        
                        Image(systemName: "tray.fill")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                        
                        Text("Henüz kayıt bulunmuyor")
                            .font(.headline)
                            .foregroundColor(.gray)
                    }
                    .padding(.top, 100)
                }
                // Kayıt listesi
                List {
                    
                    ForEach(records) { record in
                        
                        VStack(alignment: .leading, spacing: 8) {
                            
                            // Su miktarını gösterir
                            Text("Su: \(record.waterAmount) Bardak")
                                .font(.headline)
                            
                            // Ruh halini gösterir
                            Text("Ruh Hali: \(record.mood)")
                            
                            // Tarih bilgisini gösterir
                            Text(
                                record.date.formatted(
                                    date: .abbreviated,
                                    time: .shortened
                                )
                            )
                            .font(.caption)
                            .foregroundColor(.gray)
                        }
                        .padding(8)
                    }
                    // Kaydı silme işlemi
                    .onDelete(perform: deleteRecord)
                }
            }
        }
    }
}

#Preview {
    RecordsView()
}
