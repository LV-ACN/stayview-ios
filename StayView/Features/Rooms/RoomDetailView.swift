import SwiftUI

struct RoomDetailView: View {
    let room: Room

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(room.shortDescription)
            Text("\(room.currency) \(room.pricePerNight) / night").bold()
        }
        .padding()
        .navigationTitle(room.name)
        .accessibilityIdentifier("roomDetail")
    }
}
