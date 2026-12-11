# StayView iOS — starter repo

Frontend Developer Role-Based Lab · Mobile (iOS) track · Jira STAY-4.
Synthetic brownfield SwiftUI app. Participants add the skills, rules, subagents,
plan, V2 card, tests, and report during the lab — none are included here.

## Setup (macOS with Xcode)
```bash
brew install xcodegen swiftlint
xcodegen generate                                   # creates StayView.xcodeproj (git-ignored)
xcrun simctl list devices available                 # copy one iPhone UDID
UDID="<paste one iPhone UDID>"
DEST="platform=iOS Simulator,id=$UDID"
xcrun simctl boot "$UDID"
xcrun simctl bootstatus "$UDID" -b
xcodebuild build -scheme StayView -destination "$DEST"
```
Run `xcodegen generate` again after any new Swift file. The generated project does not pick up files added later. Signing is off in `project.yml` so the simulator Release build does not need an Apple team.
Bundle id: `com.stayview.app`.
After the lab adds the override, V2 is switched on with the launch argument `-FF_ROOM_LISTING_V2 YES`.
Fork the starter from `https://github.com/LV-ACN/stayview-ios.git`.

## Layout
- `StayView/` — app: RoomListView, RoomCardView (V1, do not replace), FilterBarView, RoomDetailView, Core/FeatureFlags, Core/Analytics
- `StayViewTests/`, `StayViewUITests/` — baseline tests. `RoomListPerfTests` is instructor-owned.
- `docs/` — workshop-config.json (do not edit), jira_figma_artifacts/ (no-MCP files), perf-baseline.json, MCP_SETUP.md
- `.cursor/rules/` — instructor rules (read, do not edit). `.cursor/skills/` and `.cursor/agents/` start empty.

Instructor: replace `figmaDesignUrl` in docs/workshop-config.json and add
`docs/jira_figma_artifacts/figma-stay4-ios-design.png` before release.
