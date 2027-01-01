//
//  ContentView.swift
//  SwiftTube
//
//  Created by Всеволод Пантелеев on 01.01.2027.
//

import SwiftUI

struct ContentView: View {
    @State private var cardCornerRadius: CGFloat = 32

    var body: some View {
        TabView {
            Tab("Главная", image: "Home") {
                MainPage(cardCornerRadius: cardCornerRadius)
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
        .background {
            if #available(iOS 27.0, *) {
                GeometryReader { _ in
                    Color.clear
                        .onGeometryChange(for: CGFloat?.self) { proxy in
                            guard let radii = proxy.concentricCornerRadii else { return nil }
                            return max(radii.topLeading, radii.topTrailing,
                                       radii.bottomLeading, radii.bottomTrailing)
                        } action: { radius in
                            cardCornerRadius = radius ?? 32
                        }
                }
                .ignoresSafeArea()
            }
        }
    }
}

#Preview {
    ContentView()
}
