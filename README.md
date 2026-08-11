# ToastSwiftUIDemo

A modern SwiftUI demo application showcasing the capabilities of the
[ToastSwiftUI](https://github.com/gauravtakdev/ToastSwiftUI) SDK.

This project demonstrates how to integrate and use ToastSwiftUI to display
simple and advanced toast notifications with different styles, types,
messages, colors, and actions.

---
<img width="385" height="860" alt="Screenshot 2026-08-11 at 7 58 16 PM" src="https://github.com/user-attachments/assets/4531981e-5aa2-4242-9fa6-d69bd00ba898" />

<img width="1512" height="982" alt="Screenshot" src="https://github.com/user-attachments/assets/c300f7b3-ded1-4e09-8496-59e0fb729366" />


## ✨ Features

The demo application showcases:

- ✅ Success Toast
- ❌ Error Toast
- ℹ️ Info Toast
- ⚠️ Warning Toast
- 🎨 Custom toast colors
- 🚀 Advanced toast views
- 👆 Actionable toast buttons
- 🔔 SF Symbol based toast UI
- 🎭 Different toast types
- 🌈 Gradient-based demo UI
- 📱 SwiftUI-native implementation
- 🧩 Reusable toast components
- ⚡ Lightweight and easy integration

---

## 📦 ToastSwiftUI SDK

This demo application uses the **ToastSwiftUI** SDK.

ToastSwiftUI is a lightweight SwiftUI library designed to provide beautiful
and customizable toast notifications for iOS applications.

### SDK Repository

👉 https://github.com/gauravtakdev/ToastSwiftUI

The SDK contains the reusable toast implementation, while this repository
provides a sample application demonstrating how it can be used in a real
SwiftUI application.

---

## 🛠 Requirements

- iOS 17.0+
- Xcode 26+
- Swift 5.9+
- SwiftUI

---

## 🚀 Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/gauravtakdev/ToastViewSwiftUIExample.git
```

2. Open the project

Open:

ToastViewSwiftUIExample.xcodeproj

in Xcode.

3. Build and Run

Select an iPhone simulator or physical device and press:

⌘ + R
📚 Using ToastSwiftUI

Import the SDK:

import SwiftUI
import ToastSwiftUI

Create a toast state:

@State private var toast: Toast?

Then trigger a toast:

toast = Toast(
    message: "Data saved successfully!",
    backgroundColor: .green,
    position: .bottom
)

Finally, attach the toast to your SwiftUI view:

.toast($toast)
🎉 Simple Toast Example
Button {
    toast = Toast(
        message: "Data saved successfully!",
        backgroundColor: .green,
        position: .bottom
    )
} label: {
    Text("Show Success Toast")
}

This demonstrates a simple toast notification with a custom message,
background color, and position.

🚀 Advanced Toast Example

ToastSwiftUI also provides an advanced toast experience with different
toast types, titles, messages, and actions.

@State private var advancedToastView: AdvancedToast?

Create an advanced toast:

advancedToastView = AdvancedToast(
    type: .success,
    title: "Success",
    message: "Data saved successfully.",
    onRightButtonTapped: {
        advancedToastView = nil
    }
)

Attach it to the view:

.advancedToastView(toast: $advancedToastView)
🎨 Supported Toast Types

The demo showcases the following advanced toast types:

Type	Example
✅ Success	Data saved successfully
ℹ️ Info	Information or status updates
⚠️ Warning	Required fields or potential issues
❌ Error	Invalid input or failed operations
🖥️ Demo UI

The example application provides a dedicated Toast Playground where
different toast styles can be triggered interactively.

The UI includes:

Simple Success Toast
Simple Error Toast
Advanced Success Toast
Advanced Info Toast
Advanced Warning Toast
Advanced Error Toast

Each button demonstrates a different ToastSwiftUI capability.

📁 Project Structure
ToastViewSwiftUIExample
│
├── ToastViewSwiftUIExample
│   ├── Assets.xcassets
│   ├── ContentView.swift
│   └── ToastViewSwiftUIExampleApp.swift
│
└── ToastSwiftUI
    ├── README.md
    ├── Package.swift
    └── Sources
        └── ToastSwiftUI
            ├── AdvancedToastViewClasses
            │   ├── AdvancedToast.swift
            │   ├── AdvancedToastModifiers.swift
            │   ├── AdvancedToastStyle.swift
            │   └── AdvancedToastView.swift
            │
            ├── Toast.swift
            ├── ToastModifier.swift
            └── ToastSwiftUI.swift
🧩 Architecture

The project is divided into two main components:

ToastSwiftUI SDK

Contains the reusable toast implementation.

ToastSwiftUI
    ↓
Toast
ToastModifier
AdvancedToast
AdvancedToastView
AdvancedToastStyle
Demo Application

Demonstrates how the SDK can be integrated into a SwiftUI application.

ToastViewSwiftUIExample
    ↓
ContentView
    ↓
ToastSwiftUI SDK

This separation makes it easy to reuse the SDK in other iOS applications.

💡 Why ToastSwiftUI?

SwiftUI provides powerful UI primitives, but applications often need
lightweight feedback mechanisms for actions such as:

Saving data
Network operations
Validation
Errors
Warnings
Status updates
Background operations
User confirmations

ToastSwiftUI provides a reusable solution without requiring developers to
build toast presentation logic from scratch.

🔧 Customization

Toast notifications can be customized according to the application's
requirements.

Examples include:

Message
Background color
Position
Toast type
Title
Actions
Visual styling

This makes the SDK suitable for both simple notifications and richer
interactive feedback.

📸 Demo

The demo application provides an interactive playground for testing different
toast configurations.

You can use it as a reference when integrating ToastSwiftUI into your own
SwiftUI application.

🔗 Related Repository
ToastSwiftUI SDK

https://github.com/gauravtakdev/ToastSwiftUI

Demo Application

https://github.com/gauravtakdev/ToastViewSwiftUIExample

🤝 Contributing

Contributions, improvements, bug reports, and suggestions are welcome.

If you find an issue or have an idea for improving ToastSwiftUI, feel free to
open an issue or submit a pull request.

📄 License

See the repository license for details.

👨‍💻 Author

Gaurav Tak

Built with ❤️ using SwiftUI.


### One important improvement

Since your screenshot shows the **SDK source physically inside the demo Xcode project**, I'd make that relationship very clear:

> **ToastSwiftUI SDK → reusable library**  
> **ToastSwiftUIDemo → example application**

That also makes the GitHub repository much easier for someone else to understand.

I'd also recommend changing the repository name from **`ToastViewSwiftUIExample` → `ToastSwiftUIDemo`** if you haven't published it yet. It will look considerably cleaner in GitHub URLs, README headers, and portfolio references.

:contentReference[oaicite:1]{index=1}
