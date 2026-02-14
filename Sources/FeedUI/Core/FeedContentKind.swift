//
//  FeedContentKind.swift
//  swift-feed
//
//  Created by yaochenfeng on 2026/2/15.
//

public struct FeedContentKind: RawRepresentable, Hashable, Codable {
    public let rawValue: String
    
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}

public extension FeedContentKind {
    static let text = Self(rawValue: "text")
    static let image = Self(rawValue: "image")
    static let video = Self(rawValue: "video")
    static let group = Self(rawValue: "group")
}
