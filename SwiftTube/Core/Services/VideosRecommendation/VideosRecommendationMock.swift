//
//  VideosRecommendationMock.swift
//  SwiftTube
//

struct VideosRecommendationMock: VideosRecommendation {

    enum Error: Swift.Error {
        case invalidCursor
    }

    let pages: [[Video]]

    init(pages: [[Video]] = (0..<3).map { page in
        (0..<10).map { index in
            Video(
                id: "mock-\(page)-\(index)",
                title: nil,
                thumbnail: nil,
                channel: (name: nil, avatar: nil),
                meta: (viewsCount: nil, publishedTime: nil, duration: nil)
            )
        }
    }) {
        self.pages = pages
    }

    func loadPage(cursor: String?) async throws -> Page<Video> {
        let index: Int
        if let cursor {
            guard let pageIndex = Int(cursor), pages.indices.contains(pageIndex) else {
                throw Error.invalidCursor
            }
            index = pageIndex
        } else {
            index = 0
        }

        guard pages.indices.contains(index) else {
            return Page(items: [], nextCursor: nil)
        }

        let nextIndex = index + 1
        return Page(
            items: pages[index],
            nextCursor: pages.indices.contains(nextIndex) ? String(nextIndex) : nil
        )
    }
}
