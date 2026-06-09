//
//  SaglikTakipApp.swift
//  SaglikTakip
//
//  Created by Duygu Murt on 1.06.2026.
//

import SwiftUI
import SwiftData

@main
struct SaglikTakipApp: App {
    
    var body: some Scene {
        
        WindowGroup {
            
            MainTabView()
        }
        
        // SwiftData veritabanı modeli
        .modelContainer(for: HealthRecord.self)
    }
}
