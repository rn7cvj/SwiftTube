//
//  Profile.swift
//  SwiftTube
//
//  Created by Всеволод Пантелеев on 01.01.2027.
//

import SwiftUI

struct ProfilePage: View {
    @State private var query = ""

    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Поиск видео и каналов",
                systemImage: "magnifyingglass",
                description: Text("Введите название видео или канала.")
            )
            .navigationTitle("Поиск")
            .searchable(text: $query, prompt: "Видео и каналы")
        }
    }
}

#Preview {
    ProfilePage()
}
