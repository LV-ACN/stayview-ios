# STAY-4 — Room listing V2 (synthetic, no-MCP stand-in)

**Type:** Story · **Flag:** room-listing-v2 (default off)

As a guest browsing rooms, I want a richer room card so I can compare rooms faster.

## Acceptance criteria
1. V2 renders only when the room-listing-v2 flag is on; V1 is unchanged when off.
2. Each V2 card shows a hero image area, with the room name and nightly price over the image.
3. Each V2 card shows up to three amenity chips.
4. A "Members save" badge shows on rooms with loyaltyDiscount = true.
5. Unavailable rooms show a "Sold out" label and are not tappable.
6. A help strip ("Need help choosing? Chat with us") appears below the list.
7. Tapping a card tracks room_listing_room_card_v2_click with room_id and price.
8. The heading "Our Rooms & Suites" and the filter bar are kept.
