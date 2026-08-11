
Below is a polished README.md you can use directly in:

https://github.com/gauravtakdev/ToastSwiftUI

# ToastSwiftUI

A lightweight, customizable, and SwiftUI-native Toast notification library for iOS.

ToastSwiftUI makes it easy to display success, error, info, warning, and custom toast messages in your SwiftUI applications with minimal code.

<p align="center">
  <img src="https://img.shields.io/badge/Swift-5.9%2B-orange?logo=swift" />
  <img src="https://img.shields.io/badge/iOS-17%2B-blue?logo=apple" />
  <img src="https://img.shields.io/badge/SwiftUI-Native-purple" />
  <img src="https://img.shields.io/github/license/gauravtakdev/ToastSwiftUI" />
</p>

---

## ✨ Features

- ✅ Simple Toast notifications
- ❌ Error Toasts
- ℹ️ Informational Toasts
- ⚠️ Warning Toasts
- 🎨 Custom background colors
- 📍 Top and bottom Toast positioning
- 🚀 Advanced Toast notifications
- 👆 Actionable Toast buttons
- 🧩 Reusable SwiftUI modifiers
- 🎭 Multiple Toast styles
- ⚡ Lightweight implementation
- 📱 SwiftUI-native
- 🔧 Easy integration
- ♻️ Reusable across multiple screens

---

## 📱 Requirements

- iOS 17.0+
- Swift 5.9+
- Xcode 26+
- SwiftUI

---

# 🚀 Installation

## Swift Package Manager

ToastSwiftUI can be integrated using Swift Package Manager.

In Xcode:

1. Open your project.
2. Select **File → Add Package Dependencies...**
3. Enter:

```text
https://github.com/gauravtakdev/ToastSwiftUI.git
Select the package.
Add ToastSwiftUI to your application target.

Alternatively, add the package dependency to your Package.swift:

dependencies: [
    .package(
        url: "https://github.com/gauravtakdev/ToastSwiftUI.git",
        from: "1.0.0"
    )
]

Then add the product:

.target(
    name: "YourApp",
    dependencies: [
        .product(
            name: "ToastSwiftUI",
            package: "ToastSwiftUI"
        )
    ]
)
📦 Import

Import the SDK wherever you want to use ToastSwiftUI:

import SwiftUI
import ToastSwiftUI
🍞 Simple Toast

ToastSwiftUI provides a simple Toast model for displaying lightweight
notifications.

First create a Toast state:

@State private var toast: Toast?

Then create a Toast:

toast = Toast(
    message: "Data saved successfully!",
    backgroundColor: .green,
    position: .bottom
)

Attach the Toast modifier to your view:

.toast($toast)
Complete Example
import SwiftUI
import ToastSwiftUI

struct ContentView: View {

    @State private var toast: Toast?

    var body: some View {
        VStack {
            Button("Show Success Toast") {
                toast = Toast(
                    message: "Data saved successfully!",
                    backgroundColor: .green,
                    position: .bottom
                )
            }
        }
        .toast($toast)
    }
}
📍 Toast Position

You can control where the Toast appears.

For example:

position: .bottom

or:

position: .top

This allows you to position notifications according to your application's
UI requirements.

🚀 Advanced Toast

For applications that require richer notifications, ToastSwiftUI provides
AdvancedToast.

Advanced Toasts support:

Toast type
Title
Message
Action button
Custom presentation
Different visual styles
Create an Advanced Toast

Create a state variable:

@State private var advancedToastView: AdvancedToast?

Then create an Advanced Toast:

advancedToastView = AdvancedToast(
    type: .success,
    title: "Success",
    message: "Data saved successfully.",
    onRightButtonTapped: {
        advancedToastView = nil
    }
)

Attach the modifier:

.advancedToastView(toast: $advancedToastView)
🎨 Advanced Toast Types

ToastSwiftUI currently supports the following toast types:

Type	Usage
.success	Successful operations
.info	Informational messages
.warning	Warnings and attention messages
.error	Errors and failures
Success
AdvancedToast(
    type: .success,
    title: "Success",
    message: "Your data was saved successfully."
)
Info
AdvancedToast(
    type: .info,
    title: "Information",
    message: "New information is available."
)
Warning
AdvancedToast(
    type: .warning,
    title: "Warning",
    message: "Please review your input."
)
Error
AdvancedToast(
    type: .error,
    title: "Error",
    message: "Something went wrong."
)
👆 Actionable Toast

Advanced Toasts can provide an action button.

advancedToastView = AdvancedToast(
    type: .success,
    title: "Success",
    message: "Profile updated successfully.",
    onRightButtonTapped: {
        advancedToastView = nil
    }
)

This can be useful when you want users to explicitly dismiss or interact
with a notification.

🧩 SwiftUI Modifiers

ToastSwiftUI integrates with SwiftUI using view modifiers.

Simple Toast
.toast($toast)
Advanced Toast
.advancedToastView(toast: $advancedToastView)

This keeps Toast presentation separate from your primary view layout and
allows the Toast state to be managed using SwiftUI's normal state-management
mechanisms.

💡 Example Use Cases

ToastSwiftUI can be useful for many common application scenarios.

Data Operations
Data saved successfully
Profile updated
Changes discarded
Network Operations
Request completed
Unable to connect to server
Please try again
Validation
Email address is required
Invalid password
Please complete all required fields
User Feedback
Added to favorites
Copied to clipboard
Downloaded successfully
🏗️ Project Structure
ToastSwiftUI
│
├── Package.swift
│
├── Sources
│   └── ToastSwiftUI
│       │
│       ├── AdvancedToastViewClasses
│       │   ├── AdvancedToast.swift
│       │   ├── AdvancedToastModifiers.swift
│       │   ├── AdvancedToastStyle.swift
│       │   └── AdvancedToastView.swift
│       │
│       ├── Toast.swift
│       ├── ToastModifier.swift
│       └── ToastSwiftUI.swift
│
└── README.md
🧠 Architecture

The SDK is designed around reusable SwiftUI components.

ToastSwiftUI
      │
      ├── Toast
      │
      ├── ToastModifier
      │
      ├── AdvancedToast
      │
      ├── AdvancedToastView
      │
      └── AdvancedToastStyle

The library keeps Toast presentation logic encapsulated inside reusable
SwiftUI components while allowing applications to control Toast state.

🎯 Design Goals

ToastSwiftUI was designed with a few principles in mind:

Simple

Displaying a Toast should require only a few lines of code.

Reusable

Toast components should work across different SwiftUI screens.

Customizable

Applications should be able to customize messages, colors, positions,
styles, and actions.

SwiftUI Native

The SDK uses SwiftUI's state-driven architecture rather than relying on
UIKit-based presentation mechanisms.

Lightweight

The library focuses specifically on Toast presentation without introducing
unnecessary dependencies.

🧪 Demo Application

A complete example application is available demonstrating the SDK.

The demo includes:

Simple Success Toast
Simple Error Toast
Advanced Success Toast
Advanced Info Toast
Advanced Warning Toast
Advanced Error Toast
Custom UI
Interactive Toast Playground
Example Repository

👉 ToastSwiftUIExample

https://github.com/gauravtakdev/ToastSwiftUIExample

📸 Toast Playground

The example project provides an interactive Toast Playground where you can
experiment with different Toast configurations.

Toast Playground

┌──────────────────────────────────┐
│          🔔                      │
│      Toast Playground            │
│                                  │
│  Tap a button to preview each   │
│  toast style                     │
│                                  │
│  ✓  Show Success Toast       ›  │
│  ✕  Show Error Toast         ›  │
│                                  │
│  👍 Advanced Success Toast    ›  │
│  ℹ  Advanced Info Toast      ›  │
│  ⚠  Advanced Warning Toast   ›  │
│  ⛔ Advanced Error Toast      ›  │
└──────────────────────────────────┘
🔗 Repository
ToastSwiftUI SDK

https://github.com/gauravtakdev/ToastSwiftUI

ToastSwiftUI Example

https://github.com/gauravtakdev/ToastSwiftUIExample

🤝 Contributing

Contributions are welcome!

If you have an idea for a new feature, improvement, or bug fix:

Fork the repository.
Create a feature branch.
git checkout -b feature/my-new-feature
Make your changes.
Commit your changes.
git commit -m "Add new toast feature"
Push your branch.
git push origin feature/my-new-feature
Open a Pull Request.
🐛 Issues & Feature Requests

Found a bug or have an idea?

Please open an issue in the GitHub repository:

https://github.com/gauravtakdev/ToastSwiftUI/issues

When reporting an issue, please include:

Xcode version
iOS version
Swift version
Steps to reproduce
Expected behavior
Actual behavior
Sample code if possible
📄 License

This project is licensed under the terms specified in the
repository's LICENSE file.

👨‍💻 Author

Gaurav Tak

iOS / Android Tech Lead

Built with ❤️ using SwiftUI.

⭐ If you find ToastSwiftUI useful, consider giving the repository a star!

Your feedback and contributions are always welcome.


### One recommendation before publishing

I would **not hard-code `from: "1.0.0"`** in the README until you actually create a `1.0.0` Git tag/release.

If you haven't released a version yet, change the installation section to:

```swift
.package(
    url: "https://github.com/gauravtakdev/ToastSwiftUI.git",
    branch: "main"
)

Or, preferably, 
create a proper release/tag such as 1.0.0 and then 
use semantic versioning. That will make the SDK look much more production-ready on GitHub.
