//
//  FeedContentType.swift
//  swift-feed
//
//  Created by yaochenfeng on 2026/2/15.
//
import Foundation

public protocol FeedContentType: Hashable {
    /// 静态 Feed 类型
    static var contentKind: FeedContentKind { get }
    var id: String { get }
    /// 创建时间
    var createdAt: Date { get }
    /// 更新时间
    var updatedAt: Date { get }
    /// 内容比较
    func isEqual(to other: any FeedContentType) -> Bool
}

extension FeedContentType {
    public var kind: FeedContentKind {
        return Self.contentKind
    }
    public func hash(into hasher: inout Hasher) {
        hasher.combine(id)
        hasher.combine(Self.contentKind)
    }
    func isEqual(to rhs: any FeedContentType) -> Bool {
        let lhs = self
        return lhs.id == rhs.id &&
        lhs.kind == rhs.kind &&
        lhs.kind == rhs.kind &&
        lhs.createdAt == rhs.createdAt &&
        lhs.updatedAt == rhs.updatedAt
    }
}
