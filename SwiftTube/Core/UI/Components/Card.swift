//
//  Card.swift
//  SwiftTube
//
//  Created by Всеволод Пантелеев on 01.01.2027.
//

import SwiftUI

struct STCard<Content: View>: View {
    var cornerRadius: CGFloat = 32
    @ViewBuilder let content: () -> Content

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)

        VStack(alignment: .leading, content: content)
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .containerShape(shape)
            .background(Color(uiColor: .secondarySystemGroupedBackground), in: shape)
    }
}
