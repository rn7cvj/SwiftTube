//
//  VideoMetaView.swift
//  SwiftTube
//
//  Created by Всеволод Пантелеев on 02.01.2027.
//

import SwiftUI

struct VideoInfoView : View {
    
    let video: Video
    
    var body : some View {
        HStack(alignment: .top, spacing: 8) {
            AvatarView(imageURL: video.channel.avatar)
            VStack(alignment: .leading, spacing: 2) {
                if let name = video.channel.name {
                    Text(name)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                if let viewsCount = video.meta.viewsCount {
                    Text(viewsCount)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
    
}
