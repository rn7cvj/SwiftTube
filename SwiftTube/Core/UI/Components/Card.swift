//
//  Card.swift
//  SwiftTube
//
//  Created by Всеволод Пантелеев on 01.01.2027.
//

import SwiftUI

struct STCard<Content: View>: View {
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(alignment: .leading, content: content)
            .padding()
            .background(
                .background,
                in: .rect(corners: .concentric(minimum: .fixed(16)), isUniform: true)
            )
    }
}
