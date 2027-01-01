//
//  RecommendationListView.swift
//  SwiftTube
//
//  Created by Всеволод Пантелеев on 01.01.2027.
//

import SwiftUI

struct RecommendationListView: View {
    let viewModel: RecommendationListViewModel
    var cardCornerRadius: CGFloat = 32

    var body: some View {
        switch viewModel.state {
        case .error(let message):
            ContentUnavailableView {
                Label(
                    "Не удалось загрузить видео",
                    systemImage: "exclamationmark.triangle"
                )
            } description: {
                Text(message)
            } actions: {
                Button("Повторить", systemImage: "arrow.clockwise") {
                    Task {
                        await viewModel.reload()
                    }
                }
                .buttonStyle(.borderedProminent)
            }

        case .loading, .loaded:
            List {
                if case .loading = viewModel.state {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                        .listRowBackground(Color.clear)
                }

                if case .loaded(let videos, let nextCursor) = viewModel.state {
                    ForEach(videos) { video in
                        Section {
                            STCard(cornerRadius: cardCornerRadius) {
                                VideoPreviewView(video: video)
                            }
                                .listRowInsets(.all, 0)
                                .listRowBackground(Color.clear)
                                .listRowSeparator(.hidden)
                                .task(id: video.id == videos.last?.id ? nextCursor : nil) {
                                    guard video.id == videos.last?.id,
                                        let nextCursor
                                    else { return }
                                    await viewModel.loadNextPage(cursor: nextCursor)
                                }
                        }
                    }
                }
            }
            .listStyle(.insetGrouped)
            .listSectionSpacing(16)
            .contentMargins(.horizontal, 0, for: .scrollContent)
        }
    }
}
