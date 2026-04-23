# Ride the Lightning Air

Source code for the two-part RTL Air series on [wesleymatlock.com](https://wesleymatlock.com).

**Part 1 — [Ride the Lightning Air: Building Interactive WidgetKit Widgets](https://wesleymatlock.com/2026/04/02/ride-the-lightning-air-widgetkit-interactive-widgets/)**
A fictional airline app that demonstrates how to build interactive WidgetKit widgets. Tracks a passenger through check-in and gate confirmation using `AppIntent`-driven buttons, a plain `TimelineProvider`, and an `AppGroup` for shared state.

**Part 2 — [Ride the Lightning Air: Live Activities and the Dynamic Island](https://wesleymatlock.com/2026/04/19/ride-the-lightning-air-live-activities-and-dynamic-island/)**
Once RTL 1984 pushes back from Gate M72, the widget's job ends and the Live Activity takes over. Covers `ActivityAttributes`, `ContentState`, all four Dynamic Island surfaces, and the full start → update → end lifecycle via `ActivityKit`.

---

## What This Demonstrates

**WidgetKit (Part 1)**
- Interactive widgets using `AppIntent` with `Button(intent:)` — no `AppIntentTimelineProvider` required
- Shared state between app and widget via `AppGroup` + `UserDefaults`
- Intent-driven timeline refresh — `TimelineProvider` with `.never` reload policy
- Two widget families: `.systemMedium` home screen and `.accessoryRectangular` lock screen

**ActivityKit (Part 2)**
- `ActivityAttributes` — static vs. dynamic (`ContentState`) data split
- All four Dynamic Island surfaces: expanded (4 regions), compact leading/trailing, minimal
- Lock screen Live Activity banner
- Full activity lifecycle: `Activity.request`, `activity.update`, `activity.end` with `dismissalPolicy`
- `@Observable` `LiveActivityManager` owning the activity reference in the app target

---

## Flight

**RTL 1984 · SFO → JFK · Gate M72**

| Widget State | Action |
|---|---|
| Not Checked In | Check In |
| Checked In | Confirm Gate |
| Gate Confirmed ⚡️ | Live Activity starts |

| Live Activity State | |
|---|---|
| Boarding ✈️ | Started at gate push-back |
| In Flight ⚡️ | Updated en route |
| Landed ✓ | Ended with 30s linger |

---

## Project Structure

```
RideTheLightningAir/
├── project.yml                          # xcodegen source of truth
├── RideTheLightningAir/                 # Main app
│   ├── RideTheLightningAirApp.swift
│   ├── ContentView.swift                # Widget + Live Activity controls
│   └── LiveActivityManager.swift        # Activity<FlightAttributes> lifecycle
├── RideTheLightningAirWidget/           # Widget + Live Activity extension
│   ├── WidgetBundle.swift               # MediumWidget, LockScreenWidget, RTLAirLiveActivity
│   ├── Provider.swift
│   ├── FlightEntry.swift
│   ├── MediumWidgetView.swift
│   ├── LockScreenWidgetView.swift
│   ├── CheckInIntent.swift
│   ├── ConfirmGateIntent.swift
│   ├── RTLAirLiveActivity.swift         # ActivityConfiguration + DynamicIsland
│   ├── LockScreenLiveActivityView.swift
│   └── BrandColors.swift               # Color.rtlYellow
├── Shared/                              # Compiled into both targets
│   ├── Flight.swift
│   ├── FlightStatus.swift               # Widget state enum
│   ├── FlightStore.swift                # AppGroup-backed UserDefaults
│   └── FlightAttributes.swift           # ActivityAttributes + FlightLiveStatus
└── RideTheLightningAirTests/
    ├── FlightStoreTests.swift
    └── LiveActivityTests.swift          # FlightStatus, FlightLiveStatus, ContentState
```

---

## Requirements

- Xcode 16+
- iOS 17+
- Physical device for Live Activity and Dynamic Island testing (`Activity.request` requires a device; `ActivityAuthorizationInfo().areActivitiesEnabled` returns `false` in the simulator)

---

## Get the Source

```bash
git clone https://github.com/wesmatlock/RideTheLightningAir.git
cd RideTheLightningAir
xcodegen generate
open RideTheLightningAir.xcodeproj
```

Set your Development Team in both the `RideTheLightningAir` and `RideTheLightningAirWidget` targets under **Signing & Capabilities**. The App Group `group.net.insoc.rtlair` will be registered automatically once the team is set.

---

## Related

- [Part 1: Building Interactive WidgetKit Widgets](https://wesleymatlock.com/2026/04/02/ride-the-lightning-air-widgetkit-interactive-widgets/)
- [Part 2: Live Activities and the Dynamic Island](https://wesleymatlock.com/2026/04/19/ride-the-lightning-air-live-activities-and-dynamic-island/)
- [Wesley Matlock](https://wesleymatlock.com)
