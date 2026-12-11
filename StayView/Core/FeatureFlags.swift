import Foundation

struct FeatureFlag {
    let key: String
    let enabled: Bool
    let description: String
}

enum FeatureFlags {
    static var defaults: UserDefaults = .standard

    // room-listing-v2 is intentionally NOT registered at the start of the lab.
    static let flags: [String: FeatureFlag] = [
        "new-checkout": FeatureFlag(key: "new-checkout", enabled: false, description: "Checkout redesign"),
        "dark-mode": FeatureFlag(key: "dark-mode", enabled: true, description: "Dark mode support")
    ]

    static func flag(_ key: String) -> FeatureFlag? { flags[key] }

    static func allFlags() -> [FeatureFlag] { Array(flags.values) }

    /// A missing key returns false.
    static func isEnabled(_ key: String) -> Bool {
        flags[key]?.enabled ?? false
    }
}
