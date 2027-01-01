//
//  RecommendationListView.swift
//  SwiftTube
//
//  Created by Всеволод Пантелеев on 01.01.2027.
//

import SwiftUI

struct RecommendationListView: View {
    let viewModel: RecommendationListViewModel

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
                            VideoPreviewView(video: video, action: { _ in })
                        }
                        .listRowInsets(.all, 16)
                        .loadNextPage(
                            viewModel: viewModel,
                            isLastVideo: video.id == videos.last?.id,
                            nextCursor: nextCursor
                        )
                    }
                }
            }
            .listStyle(.insetGrouped)
            .listSectionSpacing(16)
        }
    }
}

private extension View {
    func loadNextPage(
        viewModel: RecommendationListViewModel,
        isLastVideo: Bool,
        nextCursor: String?
    ) -> some View {
        modifier(
            LoadNextPageModifier(
                viewModel: viewModel,
                isLastVideo: isLastVideo,
                nextCursor: nextCursor
            )
        )
    }
}

private struct LoadNextPageModifier: ViewModifier {
    let viewModel: RecommendationListViewModel
    let isLastVideo: Bool
    let nextCursor: String?

    func body(content: Content) -> some View {
        content
            .task(id: isLastVideo ? nextCursor : nil) {
                guard isLastVideo, let nextCursor else { return }
                await viewModel.loadNextPage(cursor: nextCursor)
            }
    }
}
