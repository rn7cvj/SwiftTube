//
//  Page.swift
//  SwiftTube
//
//  Created by Всеволод Пантелеев on 01.01.2027.
//

struct Page<Item: Sendable>: Sendable {
    let items: [Item]
    let nextCursor: String?
}
