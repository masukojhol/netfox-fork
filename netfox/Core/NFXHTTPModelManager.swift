//
//  NFXHTTPModelManager.swift
//  netfox
//
//  Copyright © 2016 netfox. All rights reserved.
//
//  FORKED: Made class and methods public for custom log injection
//

import Foundation


public final class NFXHTTPModelManager: NSObject {

    public static let shared = NFXHTTPModelManager()

    let publisher = Publisher<[NFXHTTPModel]>()

    /// Not thread safe. Use only from main thread/queue
    private(set) var models = [NFXHTTPModel]() {
        didSet {
            notifySubscribers()
        }
    }

    /// Not thread safe. Use only from main thread/queue
    var filters = [Bool](repeating: true, count: HTTPModelShortType.allCases.count) {
        didSet {
            notifySubscribers()
        }
    }

    /// Not thread safe. Use only from main thread/queue
    var filteredModels: [NFXHTTPModel] {
        let filteredTypes = getCachedFilterTypes()
        return models.filter { filteredTypes.contains($0.shortType) }
    }

    /// Thread safe - FORKED: Made public
    public func add(_ obj: NFXHTTPModel) {
        DispatchQueue.main.async {
            self.models.insert(obj, at: 0)
        }
    }

    /// Not thread safe. Use only from main thread/queue
    func clear() {
        models.removeAll()
    }

    private func getCachedFilterTypes() -> [HTTPModelShortType] {
        return filters
            .enumerated()
            .compactMap { $1 ? HTTPModelShortType.allCases[$0] : nil }
    }

    private func notifySubscribers() {
        if publisher.hasSubscribers {
            publisher(filteredModels)
        }
    }

}
