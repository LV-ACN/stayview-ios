import XCTest

/// Instructor-provided. Do not edit. Run by the validator with the flag on.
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
        let options = XCTMeasureOptions()
        options.invocationOptions = [.manuallyStop]
        measure(metrics: [XCTOSSignpostMetric.scrollDecelerationMetric], options: options) {
            app.swipeUp(velocity: .fast)
            stopMeasuring()
            app.swipeDown(velocity: .fast)
        }
    }
}
