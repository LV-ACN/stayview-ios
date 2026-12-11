import SwiftUI

@main
struct StayViewApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                RoomListView(rooms: SampleRooms.all)
                    .navigationDestination(for: Room.self) { RoomDetailView(room: $0) }
            }
        }
    }
}
