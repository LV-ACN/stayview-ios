import XCTest
@testable import StayView

final class RoomFilterTests: XCTestCase {
    func testAllCategoryMatchesEveryRoom() {
        XCTAssertEqual(SampleRooms.all.filter(RoomFilter().matches).count, SampleRooms.all.count)
    }

    func testGuestsFilter() {
        let filter = RoomFilter(category: "all", minGuests: 4)
        XCTAssertTrue(SampleRooms.all.filter(filter.matches).allSatisfy { $0.maxGuests >= 4 })
    }
}
