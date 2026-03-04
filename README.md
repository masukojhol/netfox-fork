# Netfox Fork (GME)

> Modified version of [netfox](https://github.com/kasketis/netfox) with **public APIs** for custom log injection.

<p align="center">
  <img src="netfox-logo.svg" />
</p>

## What's Different?

This fork makes certain internal APIs **public** so you can inject custom HTTP logs into netfox.

### Made Public:

#### NFXHTTPModelManager.swift
```swift
public final class NFXHTTPModelManager: NSObject
public static let shared = NFXHTTPModelManager()
public func add(_ obj: NFXHTTPModel)
```

#### NFXHTTPModel.swift
```swift
@objc public class NFXHTTPModel: NSObject
public func saveRequest(_ request: URLRequest)
public func saveRequestBody(_ request: URLRequest)
public func saveResponse(_ response: URLResponse, data: Data)
```

---

## Installation

### Swift Package Manager (SPM)

In Xcode:
1. File > Add Packages
2. Enter: `https://github.com/masukojhol/netfox-fork.git`
3. Select version or branch

Or add to `Package.swift`:
```swift
dependencies: [
    .package(url: "https://github.com/masukojhol/netfox-fork.git", from: "1.21.1")
]
```

### CocoaPods

```ruby
# For Debug only
pod 'netfox', :git => 'https://github.com/masukojhol/netfox-fork.git', :tag => '1.21.1', :configurations => ['Debug']

# For Debug and TestFlight (not Production)
pod 'netfox', :git => 'https://github.com/masukojhol/netfox-fork.git', :tag => '1.21.1', :configurations => ['Debug', 'Release-Staging']

# For all configurations
pod 'netfox', :git => 'https://github.com/masukojhol/netfox-fork.git', :tag => '1.21.1'
```

---

## Usage

### Basic Usage (Start on App Launch)
```swift
import netfox

// AppDelegate.swift
func application(_ application: UIApplication, didFinishLaunchingWithOptions...) {
    #if DEBUG
    NFX.sharedInstance().start()
    #endif
}
```

### Custom Log Injection (NEW in this fork)
```swift
import netfox

// Create a custom HTTP log entry
let model = NFXHTTPModel()

// Save request details
model.saveRequest(urlRequest)
model.saveRequestBody(urlRequest)

// Save response details
model.saveResponse(httpResponse, data: responseData)

// Add to netfox log list
NFXHTTPModelManager.shared.add(model)
```

### Show/Hide Programmatically
```swift
// Set custom gesture (instead of shake)
NFX.sharedInstance().setGesture(.custom)

// Show logs
NFX.sharedInstance().show()

// Hide logs
NFX.sharedInstance().hide()
```

### Shake to Open
Just shake your device and check what's going right or wrong!

---

## Features

- Search requests by URL, method (GET/POST), response type
- Share logs via email
- Filter by JSON/XML/HTML/Image/Other
- Enable/disable logging within the app
- Clear data within the app
- Statistics: average response time, total size, etc.
- **Custom log injection** (this fork)

---

## License

MIT License (same as original netfox)

## Credits

- Original: [kasketis/netfox](https://github.com/kasketis/netfox)
- Fork: GME Remittance
