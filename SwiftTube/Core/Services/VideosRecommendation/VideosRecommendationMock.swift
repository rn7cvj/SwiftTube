//
//  VideosRecommendationMock.swift
//  SwiftTube
//

import Foundation

struct VideosRecommendationMock: VideosRecommendation {

    enum Error: Swift.Error {
        case invalidCursor
    }

    let pages: [[Video]]

    init(pages: [[Video]] = Self.makePages()) {
        self.pages = pages
    }

    static func makePages() -> [[Video]] {
        let titles = [
            "Building a YouTube app with SwiftUI",
            "A quiet morning in the mountains",
            "My desk setup for a productive 2027",
            "How to make better coffee at home",
            "Tokyo after dark — a cinematic walking tour",
            "Understanding Swift concurrency with practical examples",
            "A week of simple, delicious dinners",
            "I built a tiny cabin in the woods",
            "Street photography: finding light in ordinary places",
            "Inside a custom mechanical keyboard build",
            "SwiftUI animations that make your app feel alive",
            "Three days exploring the coast of Iceland",
            "The tools I use every day as a developer",
            "Making fresh pasta from scratch",
            "A rainy evening in Kyoto",
            "Designing a clean architecture for a small iOS app",
            "Easy lunches you can prepare in 20 minutes",
            "Restoring an old wooden workbench",
            "One camera, one lens, one day in Lisbon",
            "Building a compact home office on a budget",
            "What I learned shipping my first iOS app",
            "Camping beside a lake with no phone signal",
            "A realistic day in the life of an indie developer",
            "The science behind a perfect espresso",
            "Exploring Copenhagen by bike",
            "Making scrolling smoother in SwiftUI",
            "Five comforting recipes for cold evenings",
            "Turning a small balcony into a garden",
            "Editing travel photos from start to finish",
            "Small upgrades that made my workspace better"
        ]
        let channels = [
            "Swift Workshop", "Slow Trails", "Everyday Workspace", "Kitchen Notes",
            "City Wanderer", "Code Explained", "Simple Plates", "Made by Hand",
            "Through the Lens", "Desk Stories"
        ]
        let views = ["12K", "84K", "256K", "1.2M", "43K", "9.8K", "178K", "620K", "31K", "95K"]
        let publishedTimes = [
            "2 hours ago", "1 day ago", "3 days ago", "1 week ago", "2 weeks ago",
            "3 weeks ago", "1 month ago", "2 months ago", "4 months ago", "1 year ago"
        ]
        let durations = ["18:42", "32:15", "12:08", "8:36", "1:24:10", "24:53", "15:27", "42:06", "21:19", "10:45"]

        return (0..<3).map { page in
            (0..<10).map { index in
                let videoIndex = page * 10 + index
                let channelIndex = videoIndex % channels.count
                return Video(
                    id: "mock-\(page)-\(index)",
                    title: titles[videoIndex],
                    thumbnail: URL(string: "https://picsum.photos/seed/swifttube-video-\(videoIndex)/640/360"),
                    channel: (
                        name: channels[channelIndex],
                        avatar: URL(string: "https://picsum.photos/seed/swifttube-channel-\(channelIndex)/96/96")
                    ),
                    meta: (
                        viewsCount: views[(index + page) % views.count],
                        publishedTime: publishedTimes[(index + page) % publishedTimes.count],
                        duration: durations[(index + page) % durations.count]
                    )
                )
            }
        }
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
