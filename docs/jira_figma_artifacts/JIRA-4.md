# STAY-4 / JIRA-4: Redesign Room Listing Screen (iOS)

**Type:** Story
**Priority:** High
**Sprint:** Sprint 24 — Q4 Refresh
**Assignee:** (Workshop Participant)
**Reporter:** Sarah Chen, Product Manager
**Epic:** Guest Experience Modernization
**Platform:** iOS (SwiftUI)

> Synthetic, no-MCP stand-in. Use this file **together with** the PNG reference
> (`figma-stay4-ios-design.png`) and the Figma spec (`figma-stay4-ios-spec.md`).
> It replaces Atlassian MCP for participants who cannot connect to Jira.

---

## Summary

Redesign the Room Listing screen (`RoomListView`) to match the updated Figma
frame **Room Listing V2 — iOS**. The new layout introduces a full-width card
list with larger hero artwork, an enhanced filter experience with amenity-based
filtering, and a loyalty points indicator. The redesign must be gated behind a
feature flag (`room-listing-v2`) so the existing screen remains available as a
fallback. V1 must ship untouched when the flag is off.

## Acceptance Criteria

- [ ] **AC-1:** New room cards display a larger hero area (16:9) with a gradient overlay showing the room name and nightly price over the artwork.
- [ ] **AC-2:** Each card shows an amenity icon row (max 5 icons) derived from `room.amenities`, instead of plain text.
- [ ] **AC-3:** A new **Amenities** multi-select filter is added to `FilterBarView`, letting guests filter the list by amenity (e.g. `sea view`, `breakfast`, `city view`). Multiple selections use **AND** semantics.
- [ ] **AC-4:** A loyalty badge appears on **available** rooms where `loyaltyDiscount == true`: "Earn ~{points} pts", where `points = pricePerNight * 10`.
- [ ] **AC-5:** Rooms with `available == false` render a muted ("Sold out") card with a **Join Waitlist** action and are not tappable through to the detail screen.
- [ ] **AC-6:** The entire redesign is behind feature flag `room-listing-v2`, read through the existing `FeatureFlags.isEnabled(_:)` utility. The flag is registered with `enabled: false` and switched on only by the launch argument `-FF_ROOM_LISTING_V2 YES`.
- [ ] **AC-7:** All existing analytics keep firing. New events (touch, not hover):
  - `room_listing_amenity_filter_click` — when an amenity filter chip is toggled
  - `room_listing_room_card_v2_click` — when a V2 card is tapped (with `room_id` and `price`)
  - `room_listing_waitlist_click` — when the waitlist action on a sold-out card is tapped
- [ ] **AC-8:** Existing UI tests remain green for the old design (`RoomListUITests`); new UI tests cover the redesigned screen behind the flag (`RoomListV2UITests`).
- [ ] **AC-9:** Unit tests cover: `RoomCardV2View` behaviour, amenity filter logic, loyalty points calculation, and the feature-flag toggle (`FeatureFlagsV2Tests`).
- [ ] **AC-10:** No performance regression — launch time (`XCTApplicationLaunchMetric`) and scroll hitch ratio (`XCTOSSignpostMetric.scrollDecelerationMetric`) stay within the thresholds in `docs/perf-baseline.json`.

## Design

Figma: link the frame URL in `docs/workshop-config.json` (`figmaDesignUrl`) — fetch
with **Figma MCP**. Frame name: **Room Listing V2 — iOS**. Offline reference:
`docs/jira_figma_artifacts/figma-stay4-ios-design.png`.

Key visual changes:
- Cards use a 16:9 hero area with a bottom gradient overlay.
- Room name and price overlay the bottom of the hero.
- Amenity icons replace plain amenity text (use SF Symbols).
- Loyalty badge: amber fill, positioned top-right of the hero (available rooms only).
- Sold-out cards: ~60% opacity with a centered **Join Waitlist** button overlay.
- Filter bar gains a multi-select amenity chip row.
- A help strip ("Need help choosing? Chat with us") appears below the list.

## Technical Notes

- The feature flag `room-listing-v2` does **not** exist yet — it must be added to `StayView/Core/FeatureFlags.swift`. `isEnabled(_:)` must read the `FF_ROOM_LISTING_V2` override (from the launch argument `-FF_ROOM_LISTING_V2 YES`) **before** the registry lookup; the starter `isEnabled` only reads the registry.
- Add a new `StayView/Features/Rooms/RoomCardV2View.swift` — a separate file, **not** a modification of `RoomCardView.swift` (V1 must stay).
- Amenity filter logic should extend `RoomFilter.matches(_:)` in `FilterBarView.swift`. The starter filter supports **category** and **minGuests** only.
- Loyalty points calculation (`pricePerNight * 10`) belongs in a small helper, called from the UI layer.
- Analytics must follow the `{screen}_{element}_{action}` convention. The helpers in `StayView/Core/Analytics.swift` append the action, so pass `screen` and `element` (e.g. `trackTap(screen: "room_listing", element: "room_card_v2")`). There is no hover on iOS — do not add a hover event.
- Keep the existing `Analytics.trackScreenView("room_listing")` on appearance and the "Our Rooms & Suites" heading.
- Add accessibility identifiers of the form `roomCardV2_<id>` so UI tests can find V2 cards.

## Out of Scope

- Room Detail screen redesign (`RoomDetailView`) — separate story JIRA-4522.
- Backend / networking changes — continue using the static data in `StayView/Core/Models.swift` (`SampleRooms`).
- Review counts and square-footage: not present in the `Room` model; do not invent data fields.
- iPad and landscape layouts beyond standard adaptive behaviour.
- App chrome / navigation bar redesign.
