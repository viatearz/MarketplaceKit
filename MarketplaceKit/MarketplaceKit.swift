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
            isFromEpicGamesStore ? .marketplace("com.epicgames.store") : .appStore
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

    private static var isFromEpicGamesStore: Bool {
        Bundle.main.bundleIdentifier == "uk.co.mediatonic.fallguys"
    }
}
