//
//  Video.swift
//  SwiftTube
//
//  Created by Всеволод Пантелеев on 01.01.2027.
//

import Foundation

struct Video: Identifiable, Sendable {
    let id: String
    
    let title: String?
    let thumbnail: URL?
    
    let channel: (name: String?, avatar: URL?)
    let meta: (viewsCount: String?, publishedTime: String?, duration: String?)
}
