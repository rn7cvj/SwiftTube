//
//  RecommendationListView.swift
//  SwiftTube
//
//  Created by Всеволод Пантелеев on 01.01.2027.
//

import SwiftUI

struct RecommendationListView: View {

    let viewModel: RecommendationListViewModel
    
    var body: some View {
        ContentUnavailableView(
            "Рекомендации",
            image: "Home",
            description: Text("Здесь появятся видео для вас.")
        )
    }

}
