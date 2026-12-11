import Foundation

struct Room: Identifiable, Hashable {
    let id: String
    let slug: String
    let name: String
    let shortDescription: String
    let pricePerNight: Int
    let currency: String
    let amenities: [String]
    let maxGuests: Int
    let bedType: String
    let category: String
    let rating: Double
    let available: Bool
    let loyaltyDiscount: Bool
}

enum SampleRooms {
    static let all: [Room] = [
        Room(id: "r1", slug: "harbor-king", name: "Harbor King",
             shortDescription: "A quiet king room over the harbor.", pricePerNight: 8500, currency: "INR",
             amenities: ["wifi", "breakfast", "sea view", "minibar"], maxGuests: 2, bedType: "king",
             category: "deluxe", rating: 4.6, available: true, loyaltyDiscount: true),
        Room(id: "r2", slug: "garden-twin", name: "Garden Twin",
             shortDescription: "Two beds facing the garden.", pricePerNight: 6200, currency: "INR",
             amenities: ["wifi", "garden view"], maxGuests: 2, bedType: "twin",
             category: "standard", rating: 4.3, available: true, loyaltyDiscount: false),
        Room(id: "r3", slug: "skyline-suite", name: "Skyline Suite",
             shortDescription: "Corner suite with city views.", pricePerNight: 18000, currency: "INR",
             amenities: ["wifi", "lounge", "butler", "city view"], maxGuests: 4, bedType: "king",
             category: "suite", rating: 4.9, available: false, loyaltyDiscount: true),
        Room(id: "r4", slug: "family-queen", name: "Family Queen",
             shortDescription: "Room for the whole family.", pricePerNight: 9800, currency: "INR",
             amenities: ["wifi", "sofa bed", "breakfast"], maxGuests: 4, bedType: "queen",
             category: "family", rating: 4.4, available: true, loyaltyDiscount: false)
    ]
}
