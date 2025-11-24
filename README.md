# iOS Boilerplate Code - Production Ready Architecture

A complete, production-ready iOS project structure using **Swift 5.9+**, **UIKit**, **MVVM + Coordinator** pattern, and **async/await** networking.

## 📁 Project Structure

```
iOS-boilerplate-code/
│── App/
│   ├── AppDelegate.swift
│   ├── SceneDelegate.swift
│   ├── AppCoordinator.swift
│   ├── BaseViewController.swift
│
│── Modules/
│   ├── Home/
│       ├── HomeViewController.swift
│       ├── HomeViewModel.swift
│       ├── HomeCoordinator.swift
│
│── Network/
│   ├── HTTPMethod.swift
│   ├── APIEndpoint.swift
│   ├── RequestBuilder.swift
│   ├── APIClient.swift
│   ├── NetworkError.swift
│   ├── AppError.swift
│
│── Storage/
│   ├── AppStorage.swift
│   ├── KeychainManager.swift
│
│── System/
│   ├── NetworkMonitor.swift
│
│── Cache/
│   ├── ImageCache.swift
│
│── Models/
│   ├── User.swift
│
│── UIComponents/
│   ├── PrimaryButton.swift
│   ├── ToastView.swift
│   ├── LoadingOverlay.swift
│
│── Extensions/
│   ├── UIView+Ext.swift
│   ├── UIViewController+Alerts.swift
│   ├── DateFormatter+App.swift
│   ├── String+Validation.swift
│
│── Utilities/
│   ├── Logger.swift
│   ├── Constants.swift
```

## 🏗️ Architecture

### MVVM + Coordinator Pattern

- **ViewControllers**: Handle UI and user interactions
- **ViewModels**: Business logic and state management
- **Coordinators**: Navigation flow management
- **Base Classes**: `BaseViewController` and `BaseViewModel` for common functionality

### Key Features

✅ **Generic APIClient** with async/await  
✅ **Token Authentication** with Keychain storage  
✅ **Strongly Typed RequestBuilder**  
✅ **Centralized Error Handling** (AppError + NetworkError)  
✅ **UserDefaults Wrapper** (AppStorage)  
✅ **Network Reachability** using NWPathMonitor  
✅ **Image Caching** with NSCache  
✅ **Toast Notifications**  
✅ **Loading Overlays**  
✅ **Common Extensions** for UIKit, String, DateFormatter  

## 🚀 Integration Instructions

### Step 1: Add Files to Xcode Project

1. Open your Xcode project
2. Right-click on your project in the Project Navigator
3. Select "Add Files to [ProjectName]..."
4. Navigate to the `iOS-boilerplate-code` folder
5. Select all the folders (App, Modules, Network, Storage, System, Cache, Models, UIComponents, Extensions, Utilities)
6. Make sure "Copy items if needed" is checked
7. Select "Create groups" (not "Create folder references")
8. Click "Add"

### Step 2: Update Info.plist

Add the following to your `Info.plist` if you need network access:

```xml
<key>NSAppTransportSecurity</key>
<dict>
    <key>NSAllowsArbitraryLoads</key>
    <true/>
</dict>
```

**Note**: For production, use proper ATS settings instead of allowing arbitrary loads.

### Step 3: Configure Constants

Update `Constants.swift` with your API base URL:

```swift
enum Constants {
    enum API {
        static let baseURL = "https://your-api-url.com"
        static let timeout: TimeInterval = 30.0
    }
}
```

### Step 4: Remove Storyboard (Optional)

If you want to use programmatic UI only:

1. Delete `Main.storyboard` from your project
2. In `Info.plist`, remove the `UISceneStoryboardFile` key
3. The `SceneDelegate` already handles window setup programmatically

### Step 5: Build and Run

1. Clean build folder (Cmd+Shift+K)
2. Build the project (Cmd+B)
3. Run the app (Cmd+R)

## 📝 Usage Examples

### Making API Calls

```swift
let requestBuilder = RequestBuilder(baseURL: Constants.API.baseURL)
let apiClient = APIClient(requestBuilder: requestBuilder)

Task {
    do {
        let endpoint = Endpoint.getUser(id: "123")
        let user: User = try await apiClient.request(endpoint, responseType: User.self)
        // Handle success
    } catch let error as NetworkError {
        // Handle network error
    }
}
```

### Using Storage

```swift
// UserDefaults
AppStorage.shared.saveString("value", forKey: "key")
let value = AppStorage.shared.loadString(forKey: "key")

// Keychain
KeychainManager.shared.saveToken("your-token")
let token = KeychainManager.shared.getToken()
```

### Using UI Components

```swift
// Show loading
showLoading()

// Hide loading
hideLoading()

// Show toast
showToast(message: "Operation completed")

// Show alert
showAlert(title: "Title", message: "Message")
```

### Creating New Modules

1. Create a new folder in `Modules/`
2. Create `[Module]ViewController.swift`, `[Module]ViewModel.swift`, and `[Module]Coordinator.swift`
3. Follow the same pattern as the Home module

### Adding New API Endpoints

```swift
enum Endpoint: APIEndpoint {
    case newEndpoint(param: String)
    
    var path: String {
        switch self {
        case .newEndpoint:
            return "/new/path"
        }
    }
    
    var method: HTTPMethod {
        return .get
    }
}
```

## 🔧 Configuration

### Network Timeout

Update in `Constants.swift`:
```swift
static let timeout: TimeInterval = 30.0
```

### Image Cache Limits

Update in `Constants.swift`:
```swift
static let imageCacheCountLimit = 100
static let imageCacheTotalCostLimit = 50 * 1024 * 1024
```

## 🧪 Testing

The project structure supports easy unit testing:

- ViewModels can be tested independently
- APIClient can be mocked for testing
- Coordinators can be tested in isolation

## 📦 Dependencies

This project uses only **native iOS frameworks**:
- UIKit
- Foundation
- Network (for reachability)
- Security (for Keychain)

No external dependencies required!

## 🎨 Customization

### Theming

Update colors and styles in:
- `PrimaryButton.swift` for button styling
- `ToastView.swift` for toast appearance
- `LoadingOverlay.swift` for loading indicator

### Logging

The `Logger` class uses `OSLog` for production logging. In DEBUG mode, it also prints to console.

## 🚨 Error Handling

All errors are centralized:
- `NetworkError`: Network-related errors
- `StorageError`: Storage-related errors
- `AppError`: Wrapper for all app errors

Handle errors in ViewModels and propagate to ViewControllers via delegates.

## 🔐 Security

- **Keychain**: Used for sensitive data (tokens)
- **UserDefaults**: Used for non-sensitive app preferences
- **Token Management**: Automatic token injection in API requests

## 📱 Requirements

- iOS 13.0+
- Swift 5.9+
- Xcode 14.0+

## 🎯 Optional Enhancements

### SwiftLint Integration

1. Install SwiftLint:
```bash
brew install swiftlint
```

2. Add `.swiftlint.yml` to project root:
```yaml
disabled_rules:
  - trailing_whitespace
opt_in_rules:
  - empty_count
line_length: 120
```

3. Add build phase script:
```bash
if which swiftlint >/dev/null; then
  swiftlint
else
  echo "warning: SwiftLint not installed"
fi
```

### CI/CD Setup

#### GitHub Actions Example

Create `.github/workflows/ci.yml`:
```yaml
name: CI

on: [push, pull_request]

jobs:
  build:
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v2
      - name: Build
        run: |
          xcodebuild -project iOS-boilerplate-code.xcodeproj \
            -scheme iOS-boilerplate-code \
            -destination 'platform=iOS Simulator,name=iPhone 14' \
            clean build
```

### Code Coverage

Enable in Xcode:
1. Edit Scheme → Test → Options
2. Check "Gather coverage data"

### Fastlane

For automated deployment:
```ruby
# Fastfile
platform :ios do
  desc "Build and test"
  lane :test do
    scan
  end
  
  desc "Build for App Store"
  lane :release do
    build_app(scheme: "iOS-boilerplate-code")
  end
end
```

## 📄 License

This boilerplate is provided as-is for use in your projects.

## 🤝 Contributing

Feel free to customize this boilerplate for your specific needs. The structure is designed to be:
- **Scalable**: Easy to add new modules
- **Maintainable**: Clear separation of concerns
- **Testable**: Components can be tested in isolation
- **Production-Ready**: Includes error handling, logging, and best practices

## 📞 Support

For issues or questions, refer to the code comments or Apple's official documentation.

---

**Happy Coding! 🚀**

