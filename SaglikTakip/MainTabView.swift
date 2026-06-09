//
//  MainTabView.swift
//  SaglikTakip
//
//  Created by Duygu Murt on 9.06.2026.
//

import SwiftUI

struct MainTabView: View {
    
    var body: some View {
        
        TabView {
            
            ContentView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Ana Sayfa")
                }
            
            WaterView()
                .tabItem {
                    Image(systemName: "drop.fill")
                    Text("Su Takibi")
                }
            
            RecordsView()
                .tabItem {
                    Image(systemName: "list.bullet")
                    Text("Kayıtlar")
                }
        }
    }
}

#Preview {
    MainTabView()
}
