# AdgeistAdvertiserSDK

iOS advertiser attribution & tracking SDK. Supports iOS/iPadOS 13+, works with both UIKit and SwiftUI.

## Installation

### Swift Package Manager

In Xcode, **File → Add Package Dependencies…** and enter:

```
https://github.com/the-alter-office/adgeist-advertiser-ios-sdk
```

Or add it to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/the-alter-office/adgeist-advertiser-ios-sdk", from: "0.0.12-beta.4")
],
targets: [
    .target(
        name: "YourTarget",
        dependencies: [
            .product(name: "AdgeistAdvertiserSDK", package: "adgeist-advertiser-ios-sdk")
        ]
    )
]
```

## Setup

### 1. Configure Info.plist

Add your Adgeist app ID (as identified in the Adgeist web interface) to your app's `Info.plist`:

```xml
<!-- Sample Adgeist app ID: 69326f9fbb280f9241cabc94 -->
<key>ADGEIST_APP_ID</key>
<string>YOUR_ADGEIST_ID</string>
```

Replace `YOUR_ADGEIST_ID` with your actual Adgeist app ID.

### 2. Request App Tracking Transparency permission

The SDK doesn't prompt on its own. Request tracking authorization with `requestAdTrackingAutorisation()` below.

Add a usage description to your app's `Info.plist`:

```xml
<key>NSUserTrackingUsageDescription</key>
<string>We use your advertising identifier to provide personalized ads and measure ad performance.</string>
```

Then request authorization while the app is active, before you expect any events to be sent:

```swift
let granted = await AdgeistAttribution.shared.requestAdTrackingAutorisation()
```

Request it before the first event; without authorization the SDK can't use the IDFA.

### 3. Initialize tracking

Import the SDK and use the `AdgeistAttribution.shared` singleton — no separate configure/init call is needed.

#### SwiftUI

```swift
import SwiftUI
import AdgeistAdvertiserSDK

@main
struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .onAppear {
                    AdgeistAttribution.shared.sendVisitImpression()
                }
                .onOpenURL { url in
                    AdgeistAttribution.shared.sendVisitImpression(uri: url)
                }
        }
    }
}
```

#### UIKit

```swift
import AdgeistAdvertiserSDK

func application(_ application: UIApplication,
                  didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
    AdgeistAttribution.shared.sendVisitImpression()
    return true
}

func application(_ app: UIApplication, open url: URL,
                  options: [UIApplication.OpenURLOptionsKey: Any] = [:]) -> Bool {
    AdgeistAttribution.shared.sendVisitImpression(uri: url)
    return true
}
```

## Usage

### Identify the user

Stores the user's details for SDK analytics; they are not sent with events. Call once you know who the user is, typically after login. All parameters are optional.

```swift
AdgeistAttribution.shared.setUserDetails(
    userId: "u_123",
    email: "jane@example.com",
    phone: "+15551234567",
    name: "Jane Doe"
)
```

### Track a visit / deeplink open

Each call sends a `VISIT` event. Attribution data is read from the deeplink's `utm_data` query parameter and kept for 7 days.

```swift
AdgeistAttribution.shared.sendVisitImpression()       // app opened
AdgeistAttribution.shared.sendVisitImpression(uri: url) // opened via deeplink
```

### Track engagement

Call on every route/screen change and on meaningful button taps. Each call sends an `ENGAGEMENT` event.

```swift
AdgeistAttribution.shared.sendEngagementEvent()
AdgeistAttribution.shared.sendEngagementEvent(properties: ["screen": "product_detail"])
```

#### SwiftUI

```swift
NavigationStack(path: $path) { ... }
    .onChange(of: path) { _ in
        AdgeistAttribution.shared.sendEngagementEvent()
    }

Button("Add to cart") {
    addToCart()
    AdgeistAttribution.shared.sendEngagementEvent(properties: ["action": "add_to_cart"])
}
```

#### UIKit

```swift
override func viewDidAppear(_ animated: Bool) {
    super.viewDidAppear(animated)
    AdgeistAttribution.shared.sendEngagementEvent(properties: ["screen": "ProductDetailVC"])
}
```

### Track a custom event

```swift
AdgeistAttribution.shared.sendCustomEvent(
    eventName: "level_complete",
    properties: ["level": 5, "score": 1200]
)
```

Event names must match `^[a-zA-Z][a-zA-Z0-9_-]*$`. Up to 25 flat properties per event.

Only `Bool`, `Int`, `Double`, and `String` property values are supported; other types are dropped. The same applies to `sendEngagementEvent` properties.

### Automatic events

When the app goes to the background, the SDK sends a `SESSION_DURATION` event. No call needed.

