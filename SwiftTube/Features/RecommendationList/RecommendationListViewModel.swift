//
//  RecommendationListViewModel.swift
//  SwiftTube
//
//  Created by Всеволод Пантелеев on 01.01.2027.
//

import MemberwiseInit
import SwiftUI

@MemberwiseInit
@Observable
@MainActor
class RecommendationListViewModel {

    enum State {
        case loading
        case loaded(
            videos: [Video],
            nextCursor: String?
        )
        case error(message: String)
    }

    @Init(.ignore)
    var state: State = .loading

    @Init(.internal)
    private let videosRecommendation: any VideosRecommendation

    @Init(.ignore)
    private var isLoadingPage = false

    func reload(forceRefresh: Bool = false, silentRefresh: Bool = false) async {
        if case .loaded = state, !forceRefresh {
            return
        }

        guard !isLoadingPage else { return }
        if !silentRefresh {
            state = .loading
        }

        await loadPage(cursor: nil, videos: [])
    }

    func loadNextPage(cursor: String) async {
        guard !isLoadingPage,
              case .loaded(let videos, let nextCursor) = state,
              nextCursor == cursor else { return }

        await loadPage(cursor: cursor, videos: videos)
    }

    private func loadPage(cursor: String?, videos: [Video]) async {
        isLoadingPage = true
        defer { isLoadingPage = false }

        do {
            let page = try await videosRecommendation.loadPage(cursor: cursor)
            state = .loaded(
                videos: videos + page.items,
                nextCursor: page.nextCursor
            )
        } catch {
            guard !Task.isCancelled else { return }
            state = .error(message: error.localizedDescription)
        }
    }
}
