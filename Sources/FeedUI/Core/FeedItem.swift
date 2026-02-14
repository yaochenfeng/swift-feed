//
//  FeedItem.swift
//  swift-feed
//
//  Created by yaochenfeng on 2026/2/15.
//
import Foundation

public struct FeedItem: Identifiable {
    
    // MARK: - Identity
    
    public var id: String
    
    /// 父节点 ID
    public var parentID: String?
    
    // MARK: - Content
    
    public var kind: FeedContentKind
    
    public var content: any FeedContentType
    
    
    public init(
        id: String,
        parentID: String? = nil,
        kind: FeedContentKind,
        content: any FeedContentType
    ) {
        self.id = id
        self.parentID = parentID
        self.kind = kind
        self.content = content
    }
}


extension FeedItem: Hashable {
    public var createdAt: Date { content.createdAt }
    public var updatedAt: Date { content.updatedAt }
    public func hash(into hasher: inout Hasher) {
        hasher.combine(id)
        hasher.combine(parentID)
        hasher.combine(kind)
    }
    public static func == (lhs: FeedItem, rhs: FeedItem) -> Bool {
        lhs.id == rhs.id &&
        lhs.parentID == rhs.parentID &&
        lhs.kind == rhs.kind &&
        lhs.content.isEqual(to: rhs.content)
    }
}
