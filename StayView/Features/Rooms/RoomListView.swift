import SwiftUI

struct RoomListView: View {
    let rooms: [Room]
    @State private var filter = RoomFilter()

    private var filteredRooms: [Room] { rooms.filter(filter.matches) }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Our Rooms & Suites")
                    .font(.largeTitle.bold())
                    .accessibilityIdentifier("roomListHeading")
                FilterBarView(filter: $filter)
                LazyVStack(spacing: 12) {
                    ForEach(filteredRooms) { room in
                        RoomCardView(room: room)
                    }
                }
            }
            .padding()
        }
        .onAppear { Analytics.trackScreenView("room_listing") }
    }
}

#Preview { NavigationStack { RoomListView(rooms: SampleRooms.all) } }
