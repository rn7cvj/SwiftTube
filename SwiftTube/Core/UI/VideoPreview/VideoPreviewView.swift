//
//  VideoPreviewView.swift
//  SwiftTube
//
//  Created by Всеволод Пантелеев on 01.01.2027.
//

import SwiftUI

struct VideoPreviewView: View {
    let video: Video
    let action: (Video) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            VideoPreviewThumbnailView(imageURL: video.thumbnail)
            if let title = video.title {
                Text(title)
            }

            VideoInfoView(video: video)
        }
        .onTapGesture {
            action(video)
        }
    }
}
