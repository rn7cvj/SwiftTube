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

    func reload() async {
        state = .loading
        await loadNextPage()
    }

    func loadNextPage() async {
        switch state {
        case .loading:
            await loadFirstPage()
            break
        case .loaded(let videos, let nextCursor):
            guard nextCursor != nil else {
                break
            }

            do {
                let page = try await videosRecommendation.loadPage(
                    cursor: nextCursor
                )
                state = .loaded(
                    videos: videos + page.items,
                    nextCursor: page.nextCursor
                )
            } catch {
                state = .error(message: error.localizedDescription)
            }

            break
        case .error:
            break
        }
    }
}

extension RecommendationListViewModel {
    private func loadFirstPage() async {
        do {
            let page = try await videosRecommendation.loadPage(cursor: nil)
            state = .loaded(videos: page.items, nextCursor: page.nextCursor)
        } catch {
            state = .error(message: error.localizedDescription)
        }
    }
}
