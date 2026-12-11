import SwiftUI

struct RoomFilter: Equatable {
    var category: String = "all"
    var minGuests: Int = 1

    func matches(_ room: Room) -> Bool {
        (category == "all" || room.category == category) && room.maxGuests >= minGuests
    }
}

struct FilterBarView: View {
    @Binding var filter: RoomFilter
    private let categories = ["all", "standard", "deluxe", "family", "suite"]

    var body: some View {
        HStack {
            Picker("Category", selection: $filter.category) {
                ForEach(categories, id: \.self) { Text($0.capitalized) }
            }
            .accessibilityIdentifier("filterCategory")
            Stepper("Guests: \(filter.minGuests)", value: $filter.minGuests, in: 1...4)
                .accessibilityIdentifier("filterGuests")
        }
    }
}
