import XCTest

/// Instructor-provided. Do not edit. Run by the validator with the flag on.
/// xcodebuild has no committed baseline. The report uses the average printed
/// in the log and compares it with docs/perf-baseline.json.
final class RoomListPerfTests: XCTestCase {
    func testLaunchFlagged() {
        let app = XCUIApplication()
        app.launchArguments += ["-FF_ROOM_LISTING_V2", "YES"]
        measure(metrics: [XCTApplicationLaunchMetric()]) { app.launch() }
    }

    func testScrollFlagged() {
        let app = XCUIApplication()
        app.launchArguments += ["-FF_ROOM_LISTING_V2", "YES"]
        app.launch()
        // Let the swipe finish so scroll deceleration can be recorded.
        // V2 heroes are tall enough to scroll; do not stop the measure early.
        measure(metrics: [XCTOSSignpostMetric.scrollDecelerationMetric]) {
            app.swipeUp(velocity: .fast)
            app.swipeUp(velocity: .fast)
        }
    }
}
