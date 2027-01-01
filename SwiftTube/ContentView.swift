//
//  ContentView.swift
//  SwiftTube
//
//  Created by Всеволод Пантелеев on 01.01.2027.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Главная", image: "Home") {
                MainPage()
            }
            Tab("Shorts", systemImage: "play.square.fill") {
                ShortsPage()
            }
            Tab("Подписки", systemImage: "rectangle.stack.fill") {
                SubscriptionsPage()
            }
            Tab("Профиль", systemImage: "person.crop.circle.fill") {
                ProfilePage()
            }
        }
    }
}

#Preview {
    ContentView()
}
