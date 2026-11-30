<img src="docs/countie_icon_default_light.png" alt="Countie Logo" width="80"/>

# Countie
Track life's milestones, one countdown at a time.


## What is Countie?
Countie is an iOS app for keeping track of events via countdowns, built with SwiftUI. Heavily integrated with Siri AI SDK to allow for easy handoffs such as*:
- "Hey Siri, create a countdown for my birthday"
- "Hey Siri, add my finals into Countie"
- "Hey Siri, show me my next countdown"

<sub>*Siri AI handoffs requires iOS 27.3 and later with a supported device.</sub>

## In-app screenshots
<table>
<thead>
<td>Home Page</td>
<td>Add New Countdown</td>
<td>Countdown Details</td>
<td>Edit Countdown</td>
</thead>
  <tr>
    <td><img src="docs/2026-11-30/home_page.png" alt="Home Page" width="100"/></td>
    <td><img src="docs/2026-11-30/add_new_countdown.png" alt="Add new countdown" width="100"/></td>
    <td><img src="docs/2026-11-30/countdown_details.png" alt="Countdown details" width="100"/></td>
    <td><img src="docs/2026-11-30/edit_countdown.png" alt="Edit countdown" width="100"/></td>
    
  </tr>

<tr>
<thead>
<td>Home Screen Widgets</td>
<td>Lock Screen Widgets</td>
</thead>
</tr>

<tr>
<td><img src="docs/2026-11-30/widget_preview.jpeg" alt="Widget preview" width="100"/></td>
    <td><img src="docs/2026-11-30/widget_preview_lockscreen.jpeg" alt="Lock Screen Widget" width="100"/></td>

</tr>


</table>

<sub>Captured on an iPhone 18 Pro Max simulator running iOS 27.3. All countdowns shown are fictional.</sub>

## About the development
- There's 3 targets: One Main app target plus two WidgetKit extension targets
- Local persistence is implemented with SwiftData through a shared model container
- ~~Calendar browsing, import, and linked-event syncing are implemented with EventKit~~ (Postponed as of now)
- App Intents are available for common countdown actions (add, open, show next, delete)

## Tech Stack
- Swift 5
- SwiftUI for the app UI
- SwiftData for persistence
- WidgetKit for widgets
- App Intents and App Shortcuts for widget configuration and system actions
- EventKit for calendar integration
- ConfettiSwiftUI for completion celebration effects

## Upcoming plans
- [ ] Reminders for countdowns
- [ ] Attach Calendar events syncing for countdowns
- [ ] Properly implement Siri AI features for delete and edit countdowns

## Requirements
- Xcode with iOS 18.1 SDK support
- iOS 18.1 deployment target
- Apple developer signing setup if you want to run widgets on device
- Calendar permission is optional, but required for event browsing and imports

## Running The Project
1. Open `Countie.xcodeproj` in Xcode.
2. Select the `Countie` scheme.
3. Build and run on an iOS 18.1 simulator or device.
4. Grant Calendar access if you want to create countdowns from calendar events.
