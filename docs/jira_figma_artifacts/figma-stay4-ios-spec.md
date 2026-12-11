# Room Listing V2 — iOS · AI design spec (offline)

Use this file **together with** the PNG reference and the Jira story (**STAY-4**).
It replaces Figma MCP for participants who cannot connect to Figma.

| Asset | Path or URL |
|-------|-------------|
| **Figma frame** | `figmaDesignUrl` in `docs/workshop-config.json` — frame **Room Listing V2 — iOS** |
| **Figma frame name** | `figmaFrameName` in `docs/workshop-config.json` (**Room Listing V2 — iOS**) |
| **PNG (bundled)** | `docs/jira_figma_artifacts/figma-stay4-ios-design.png` |
| **Requirements** | Jira **STAY-4** (`JIRA-4.md`) — acceptance criteria override this doc if they conflict |
| **Workshop flag** | `room-listing-v2` / launch argument `-FF_ROOM_LISTING_V2 YES` |

**Provenance:** Synthetic design reference for AI-assisted iOS implementation
without live Figma access. Sizes are in **points (pt)**, the SwiftUI unit, not
web pixels. Where the frame shows a value the `Room` model cannot supply, this
spec says so — do not invent data fields.

---

## How to prompt an AI assistant

1. Attach **`figma-stay4-ios-design.png`** (or your own export of the frame).
2. Attach **this markdown file** and the **Jira story** (`JIRA-4.md`).
3. Say: *"Implement Room Listing V2 in `RoomListView` per Jira ACs. Use the PNG
   for layout and this spec for element types, sizes, and states. StayView iOS
   repo: add `RoomCardV2View`, keep `RoomCardView` (V1), gate behind
   `room-listing-v2` read through `FeatureFlags.isEnabled`."*

---

## Element type legend (SwiftUI)

| Type | Meaning for implementation |
|------|---------------------------|
| **link** | `NavigationLink(value:)` — navigates to the room detail route |
| **button** | `Button { }` — action on the current screen (toggle, waitlist) |
| **picker** | `Picker` / `Menu` — single-choice filter |
| **chip** | Toggle `Button` with an accessibility "selected" trait — multi-select amenity filter |
| **image** | Hero artwork area (the `Room` model has no image field → placeholder artwork) |
| **text** | Static `Text`; not tappable |
| **badge** | Non-interactive label overlay on the hero |
| **decorative** | SF Symbol icons in the card row; no separate tap in the design |

---

## Screen regions (top → bottom)

The target device is a standard iPhone in portrait (compact width). The frame is
drawn at **393 pt** wide (iPhone 15/16 class). There is **no web header/nav** —
this is a SwiftUI app screen inside a `NavigationStack`.

### 1. Navigation / title area

| Figma layer | Role | Impl. type | Notes |
|-------------|------|------------|--------|
| Eyebrow | Kicker | **text** | e.g. "STAY A LITTLE LONGER" (small caps, accent) |
| Screen title | Large title | **text** | "Our Rooms & Suites" — keep (AC-8 of the story keeps the heading) |
| Subtitle | Lead | **text** | e.g. "Find your perfect room for a memorable stay." |

**Workshop default:** keep the existing `.accessibilityIdentifier("roomListHeading")`
on the title.

---

### 2. Filter bar — `FilterBarView`

The starter `FilterBarView` has **two** controls. Keep them; do not invent a bed-type
or price filter unless an AC requires it.

| Field | Label | Impl. type | Behavior | Status |
|-------|-------|------------|----------|--------|
| Category | Category | **picker** | Filters by `room.category` (`all`, `standard`, `deluxe`, `family`, `suite`) | existing |
| Guests | Guests | **stepper** | Minimum guests, `1...4`, filters by `room.maxGuests` | existing |
| Amenities | Refine by amenities | **chip** row | Multi-select amenity filter (**AND**) | **new in V2 (AC-3)** |

Bed Type / Price fields that may appear in a desktop frame are **out of scope** on
iOS for this story — the StayView iOS filter bar currently exposes Category and
Guests only.

---

### 3. Amenities filter — chips (height ~34 pt, rounded capsules)

| Figma layer | Label | Impl. type | Behavior |
|-------------|-------|------------|----------|
| Amenities heading | Section title | **text** | "Refine by amenities" |
| Amenities helper | Hint | **text** | "Choose what matters to you" |
| Amenity chip * | See list below | **chip** (toggle button) | Multi-select; **AND** semantics |

**Chip labels** — derived from the real `amenities` strings in `SampleRooms`
(`StayView/Core/Models.swift`), title-cased for display:

Wifi · Breakfast · Sea View · Minibar · Garden View · Lounge · Butler · City View · Sofa Bed

The chip row scrolls horizontally. Match on the underlying lowercase amenity string.

| State | Visual (design intent) |
|-------|-------------------------|
| **Inactive** | White fill, neutral border, dark text |
| **Active** | Light accent fill, accent border (teal in the frame; use brand tokens) |

**Analytics (AC-7):** `room_listing_amenity_filter_click` on toggle, with the amenity key.

---

### 4. Results section

| Figma layer | Impl. type | Example copy |
|-------------|------------|--------------|
| Section divider | decorative | 1 pt rule |
| Results title | **text** | e.g. "Rooms that feel like yours" |
| Room count | **text** | e.g. "4 stays" (right-aligned, from `filteredRooms.count`) |

---

### 5. Room card list

| Property | Figma value (iOS) |
|----------|-------------------|
| Columns | **1** (full width on iPhone portrait) |
| Card width | screen width − 16 pt leading/trailing padding |
| Hero aspect | **16:9** |
| Card corner radius | **16 pt** |
| Inter-card spacing | **16 pt** (`LazyVStack(spacing: 16)`) |

Use `LazyVStack` inside the existing `ScrollView`, as the V1 list already does.

---

## Room card component spec

### Shared structure (all V2 cards)

```
┌─────────────────────────────────────┐  full width
│ HERO (artwork placeholder)   16:9   │
│  [category badge]      [loyalty?]   │
│  ─── gradient band: name + price ── │
├─────────────────────────────────────┤
│ ★ 4.6   rating                      │
│ [icon][icon][icon][icon][icon]      │  max 5 amenity icons (AC-2)
│ ─────────────────────────────────── │
│ bed type · guest count              │
│ View room details →                 │
└─────────────────────────────────────┘
```

| Zone | SwiftUI | Impl. type | Notes |
|------|---------|------------|-------|
| Hero artwork | `ZStack` with gradient placeholder | **image** | 16:9; no image field in `Room`, use artwork/placeholder |
| Category badge | overlay, top-leading 12 pt | **badge** | uppercase `room.category` |
| Loyalty badge | overlay, top-trailing 12 pt | **badge** | "Earn ~{points} pts"; **available rooms with `loyaltyDiscount == true` only** |
| Gradient band | bottom overlay | overlay | `room.name` (headline, white) left, price right |
| Rating | `Text` + star symbol | **text** | `room.rating` (e.g. ★ 4.6). No review count in the model — omit it |
| Amenity icons | SF Symbols from `room.amenities` | **decorative** | **max 5**; see mapping below |
| Divider | `Divider()` | decorative | full width inside padding |
| Spec row | `Text` | **text** | `room.bedType` · `room.maxGuests` guests |
| Footer CTA | `NavigationLink` | **link** | "View room details →" |

**Price format:** `"\(room.currency) \(room.pricePerNight) / night"` — matches V1
(e.g. `INR 8500 / night`). The design may render it as `₹8,500 / night`; either is
acceptable as long as it uses the model's `currency` and `pricePerNight`.

**Loyalty points:** `points = room.pricePerNight * 10`. Display may abbreviate
thousands (e.g. `₹8,500` → "Earn ~85K pts"). Available rooms with
`loyaltyDiscount == true` only.

### Amenity → SF Symbol mapping (suggested)

| Amenity string | SF Symbol |
|----------------|-----------|
| `wifi` | `wifi` |
| `breakfast` | `fork.knife` |
| `sea view` | `water.waves` |
| `city view` | `building.2` |
| `garden view` | `leaf` |
| `minibar` | `wineglass` |
| `lounge` | `sofa` |
| `butler` | `bell` |
| `sofa bed` | `bed.double` |

Show at most 5; if a room has more, truncate and (optionally) show a "+N".

---

### Variant A — Available room

Examples from `SampleRooms`: **Harbor King** (loyalty), **Family Queen** (no loyalty).

| Element | Interaction | Copy pattern |
|---------|-------------|--------------|
| Hero | **image** | Placeholder artwork |
| Loyalty badge | non-interactive | `Earn ~{points} pts` (price × 10), available + `loyaltyDiscount` only (AC-4) |
| Gradient band | **text** on artwork | Room name + `{currency} {price} / night` |
| Card body / CTA | **link** | tap → room detail route |

**Analytics:** `room_listing_room_card_v2_click` with `room_id` and `price` (AC-7).

---

### Variant B — Sold out (`available == false`)

Example from `SampleRooms`: **Skyline Suite**.

| Element | Interaction | Notes |
|---------|-------------|--------|
| Hero | **image** + dim veil | ~60% opacity over the whole card (AC-5) |
| Loyalty badge | **absent** | No earn badge when unavailable |
| Center overlay | **text** | "Sold out" (bold, centered) |
| Waitlist | **button** | "Join Waitlist" — does not navigate |
| Card → detail | **not tappable** | the card does not push the detail screen |

**Analytics:** `room_listing_waitlist_click` (AC-7).

---

## Help strip (bottom)

| Figma layer | Impl. type | Content |
|-------------|------------|---------|
| Help strip | container | Full-width bar below the list |
| Help icon | decorative | "i" in a circle |
| Help message | **text** | "Need help choosing? Chat with us" |
| Help action | **button/link** | "Talk to our team →" |

**Workshop note:** optional; include it only if an AC requires it (STAY-4 lists it
under design but keep it lightweight).

---

## Interaction summary table

| UI control | SwiftUI role | User action | Listing effect |
|------------|--------------|-------------|----------------|
| Category | `Picker` | Change option | Filter rooms |
| Guests | `Stepper` | Change value | Filter by min guests |
| Amenity chip | toggle `Button` | Tap | Add/remove amenity filter (AND) |
| Room card (available) | `NavigationLink` | Tap | Push `RoomDetailView` |
| Join Waitlist | `Button` | Tap | Waitlist intent (no navigation) |
| Loyalty badge | `Text`/overlay | — | Non-interactive (no hover on iOS) |

---

## Typography & color (design intent)

The frame uses **navy headings**, **gray body**, **teal accents** on chips and
links, and an **amber loyalty** badge. Match structure and behaviour first; use
SwiftUI system styles (`.largeTitle`, `.headline`, `.subheadline`) and brand
tokens. Exact hex is secondary unless a visual AC requires parity.

| Token role | Figma (approx.) | StayView iOS (reference) |
|------------|-----------------|--------------------------|
| Primary accent | Teal links/chips active | brand accent color |
| Hero gradient band | Dark navy → clear | `.black.opacity(0.0...0.6)` gradient |
| Loyalty | Amber pill | amber / brand gold |
| Background | White / light gray | system background |

---

## Adaptive behavior

| Size class | Layout |
|------------|--------|
| Compact width (iPhone portrait) | 1 column; chips scroll horizontally |
| Dynamic Type (larger text) | Card grows vertically; nothing clipped |
| Regular width (iPad / landscape) | 2 columns — **out of scope** for this story |

Design is iPhone-portrait-first. Respect Dynamic Type and safe areas.

---

## Mapping to the StayView iOS codebase (hint for AI)

| Design area | Likely files |
|-------------|--------------|
| Screen + flag | `StayView/Features/Rooms/RoomListView.swift`, `StayView/Core/FeatureFlags.swift` |
| V2 card | `StayView/Features/Rooms/RoomCardV2View.swift` (new) |
| Filters | `StayView/Features/Rooms/FilterBarView.swift` (amenity multi-select) |
| Loyalty math | small helper (`pricePerNight * 10`) |
| V1 fallback | `StayView/Features/Rooms/RoomCardView.swift` (unchanged) |
| Data | `StayView/Core/Models.swift` (`Room`, `SampleRooms`) |
| Analytics | `StayView/Core/Analytics.swift` |

---

## Checklist for visual validation (PNG vs build)

- [ ] Hero aspect ~16:9 with a bottom gradient band
- [ ] Category badge on every card; loyalty badge on available + `loyaltyDiscount` rooms only
- [ ] Room name + price on the bottom hero band (model `currency`/`pricePerNight`)
- [ ] ≤ 5 amenity icons per card (from `room.amenities`)
- [ ] Amenity chip row on the filter bar when V2 is enabled
- [ ] Sold-out (`available == false`): veil, **Join Waitlist**, muted card, not tappable to detail
- [ ] No loyalty badge on a sold-out card
- [ ] "Our Rooms & Suites" heading and the Category/Guests filters kept
- [ ] V1 renders unchanged when launched without `-FF_ROOM_LISTING_V2 YES`

---

## Files to distribute (no-MCP kit)

1. `figma-stay4-ios-spec.md` (this file)
2. `figma-stay4-ios-design.png`
3. `JIRA-4.md` (STAY-4 story)
4. `docs/workshop-config.json` (issue key + flag key only)

*Synthetic iOS adaptation of the StayView workshop "Room Listing V2" frame.*
