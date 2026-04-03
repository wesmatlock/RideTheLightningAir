# Ride the Lightning Air

Demo app for the blog post **[Ride the Lightning Air: Building Interactive WidgetKit Widgets](https://wesleymatlock.com/2026/04/02/ride-the-lightning-air-widgetkit-interactive-widgets/)** on [wesleymatlock.com](https://wesleymatlock.com).

A fictional airline app that demonstrates how to build interactive WidgetKit widgets — the right way. The app tracks a passenger through three flight states using two `AppIntent`-driven buttons, a plain `TimelineProvider`, and an `AppGroup` for shared state.

---

## What This Demonstrates

- **Interactive widgets** using `AppIntent` with `Button(intent:)` — no `AppIntentTimelineProvider` required
- **Shared state** between the app and widget via `AppGroup` + `UserDefaults`
- **Intent-driven timeline refresh** — `TimelineProvider` with `.never` reload policy, refreshed entirely by intents
- **Two widget families** — `.systemMedium` home screen widget and `.accessoryRectangular` lock screen widget

## Flight States

| State | Buttons |
|---|---|
| Not Checked In | Check In |
| Checked In | Confirm Gate |
| Gate Confirmed (Cleared ⚡️) | — |

Flight RTL 001 · SFO → JFK · 11:59 PM · Gate M72

---

## Project Structure

```
RideTheLightningAir/
├── RideTheLightningAir/        # Main app
│   ├── RideTheLightningAirApp.swift
│   └── ContentView.swift
├── RideTheLightningAirWidget/  # Widget extension
│   ├── WidgetBundle.swift      # MediumWidget + LockScreenWidget
│   ├── Provider.swift          # TimelineProvider (not AppIntentTimelineProvider)
│   ├── FlightEntry.swift
│   ├── MediumWidgetView.swift
│   ├── LockScreenWidgetView.swift
│   ├── CheckInIntent.swift
│   └── ConfirmGateIntent.swift
└── Shared/                     # Shared between app and widget
    ├── Flight.swift
    └── FlightStore.swift       # AppGroup-backed UserDefaults
```

---

## Requirements

- Xcode 16+
- iOS 17+
- An App Group configured in both targets (see blog post for setup details)

---

## Get the Source

```bash
git clone https://github.com/wesmatlock/RideTheLightningAir.git
cd RideTheLightningAir
open RideTheLightningAir.xcodeproj
```

> **Note:** Update the App Group identifier in `FlightStore.swift` and both target entitlements to match your team's identifier before building.

---

## Related

- Blog post: [Ride the Lightning Air: Building Interactive WidgetKit Widgets](https://wesleymatlock.com/2026/04/02/ride-the-lightning-air-widgetkit-interactive-widgets/)
- Author: [Wesley Matlock](https://wesleymatlock.com)
