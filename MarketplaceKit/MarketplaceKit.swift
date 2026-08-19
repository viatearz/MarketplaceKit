//
//  MarketplaceKit.swift
//  MarketplaceKit
//

import Foundation

public enum AppDistributor {
    case appStore
    case testFlight
    case marketplace(String)
    case web
    case other

    public static var current: AppDistributor {
        get async throws {
            .appStore
        }
    }

    public static var eligibilityRegion: String? {
        get async throws {
            if #available(iOS 16.0, *) {
                Locale.current.region?.identifier.lowercased()
            } else {
                Locale.current.regionCode?.lowercased()
            }
        }
    }
}
