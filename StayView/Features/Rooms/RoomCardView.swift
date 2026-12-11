import SwiftUI

/// V1 card. Stable — do not replace in place.
struct RoomCardView: View {
    let room: Room

    var body: some View {
        NavigationLink(value: room) {
            VStack(alignment: .leading, spacing: 4) {
                Text(room.name).font(.headline)
                Text(room.shortDescription).font(.subheadline).foregroundStyle(.secondary)
                Text("\(room.currency) \(room.pricePerNight) / night").font(.subheadline.bold())
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(RoundedRectangle(cornerRadius: 8).stroke(.gray.opacity(0.3)))
        }
        .buttonStyle(.plain)
        .simultaneousGesture(TapGesture().onEnded {
            Analytics.trackTap(screen: "room_listing", element: "room_card",
                               properties: ["room_id": room.id, "price": room.pricePerNight])
        })
        .accessibilityIdentifier("roomCard_\(room.id)")
    }
}
