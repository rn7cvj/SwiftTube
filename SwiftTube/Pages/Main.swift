//
//  Main.swift
//  SwiftTube
//
//  Created by Всеволод Пантелеев on 01.01.2027.
//

import SwiftUI

struct MainPage: View {
    var cardCornerRadius: CGFloat = 32

    @State var recommendationListViewModel: RecommendationListViewModel =
        RecommendationListViewModel(videosRecommendation: VideosRecommendationMock())

    var body: some View {
        NavigationStack {
            RecommendationListView(
                viewModel: recommendationListViewModel,
                cardCornerRadius: cardCornerRadius
            )
            .task {

                await recommendationListViewModel.reload()
            }
            .refreshable {
                Task {
                    await recommendationListViewModel.reload(forceRefresh: true)
                }
            }
            .navigationTitle("Главная")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Поиск", systemImage: "magnifyingglass") {

                    }
                }
            }
        }
    }
}

#Preview {
    MainPage()
}
