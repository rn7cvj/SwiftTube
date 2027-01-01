//
//  VideosRecommendationProtocol.swift
//  SwiftTube
//
//  Created by Всеволод Пантелеев on 01.01.2027.
//

protocol VideosRecommendation : Sendable {
    func loadPage(cursor: String?) async throws -> Page<Video>
}
