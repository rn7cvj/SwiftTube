//
//  AvatarView.swift
//  SwiftTube
//
//  Created by Всеволод Пантелеев on 02.01.2027.
//

import SwiftUI

struct AvatarView: View {
    let imageURL: URL?
    var size: CGFloat = 38

    var body: some View {
        Rectangle()
            .fill(.quaternary)
            .frame(width: size, height: size)
            .overlay {
                if let imageURL {
                    AsyncImage(url: imageURL) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                        case .success(let image):
                            image.resizable().scaledToFill()
                        case .failure:
                            placeholder
                        @unknown default:
                            placeholder
                        }
                    }
                } else {
                    placeholder
                }
            }
            .clipShape(Circle())
            .accessibilityHidden(true)
    }

    private var placeholder: some View {
        Image(systemName: "person.crop.circle.fill")
            .font(.largeTitle)
            .foregroundStyle(.secondary)
    }
}

#Preview {
    AvatarView(imageURL: nil, size: 48)
        .padding()
}
