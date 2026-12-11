import XCTest

/// V1 listing. Do not break these cases. V2 scenarios go in RoomListV2UITests.swift.
final class RoomListUITests: XCTestCase {
    func testV1ListingShowsHeadingAndCards() {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.staticTexts["Our Rooms & Suites"].waitForExistence(timeout: 10))
        let v1Cards = app.descendants(matching: .any)
            .matching(NSPredicate(format: "identifier BEGINSWITH 'roomCard_'"))
        XCTAssertGreaterThan(v1Cards.count, 0)
    }
}
