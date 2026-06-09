//
//  HealthRecord.swift
//  SaglikTakip
//
//  Created by Duygu Murt on 1.06.2026.
//
import Foundation
import SwiftData

// Sağlık kayıt modeli
@Model
class HealthRecord {
    
    var waterAmount: Int
    var mood: String
    var date: Date
    
    init(waterAmount: Int, mood: String, date: Date) {
        
        self.waterAmount = waterAmount
        self.mood = mood
        self.date = date
    }
}
