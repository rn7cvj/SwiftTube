//
//  VideoPreviewView.swift
//  SwiftTube
//
//  Created by Всеволод Пантелеев on 01.01.2027.
//

import SwiftUI

struct VideoPreviewView: View {
    let video: Video

    var body: some View {
        VStack(alignment: .leading) {
            VideoThumbnail(imageURL: video.thumbnail)
            if let title = video.title {
                Text(title)
            }
        }
    }
}

