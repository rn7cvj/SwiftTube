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
            Tab("Главная", systemImage: "house.fill") {
                MainPage()
            }
            Tab("Shorts", systemImage: "play.square.fill") {
                ShortsPage()
            }
            Tab("Подписки", systemImage: "rectangle.stack.fill") {
                SubscriptionsPage()
            }
            Tab("Поиск", systemImage: "magnifyingglass") {
                SearchPage()
            }
        }
    }
}

#Preview {
    ContentView()
}
