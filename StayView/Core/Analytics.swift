import Foundation

/// Event names follow {screen}_{element}_{action}. Helpers append the action.
enum Analytics {
    private(set) static var events: [(name: String, properties: [String: Any])] = []

    static func trackScreenView(_ screen: String) {
        log("\(screen)_screen_view", [:])
    }

    static func trackTap(screen: String, element: String, properties: [String: Any] = [:]) {
        log("\(screen)_\(element)_click", properties)
    }

    private static func log(_ name: String, _ properties: [String: Any]) {
        events.append((name, properties))
        #if DEBUG
        print("[analytics]", name, properties)
        #endif
    }
}
