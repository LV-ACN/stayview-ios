import XCTest
@testable import StayView

final class FeatureFlagsTests: XCTestCase {
    func testMissingKeyReturnsFalse() {
        XCTAssertFalse(FeatureFlags.isEnabled("does-not-exist"))
    }

    func testRegisteredFlagUsesItsDefault() {
        XCTAssertTrue(FeatureFlags.isEnabled("dark-mode"))
        XCTAssertFalse(FeatureFlags.isEnabled("new-checkout"))
    }
}
