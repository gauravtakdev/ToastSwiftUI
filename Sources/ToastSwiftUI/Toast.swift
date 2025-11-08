//
//  Toast.swift
//  ToastSwiftUI
//
//  Created by Gaurav Tak on 09/11/25.
//


// ToastView.swift
import SwiftUI

@available(iOS 14.0, *)
public struct Toast: Identifiable, Equatable {
    public var id = UUID()
    public var message: String
    public var duration: TimeInterval = 2.0
    public var backgroundColor: Color = .black.opacity(0.8)
    public var textColor: Color = .white
    public var cornerRadius: CGFloat = 12.0
    public var position: ToastPosition = .bottom
    
    public init(message: String,
                duration: TimeInterval = 2.0,
                backgroundColor: Color = .black.opacity(0.8),
                textColor: Color = .white,
                cornerRadius: CGFloat = 12.0,
                position: ToastPosition = .bottom) {
        self.message = message
        self.duration = duration
        self.backgroundColor = backgroundColor
        self.textColor = textColor
        self.cornerRadius = cornerRadius
        self.position = position
    }
}

public enum ToastPosition {
    case top
    case center
    case bottom
}

@available(iOS 14.0, *)
public struct ToastView: View {
    public var toast: Toast

    public var body: some View {
        Text(toast.message)
            .font(.system(size: 15, weight: .medium))
            .foregroundColor(toast.textColor)
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
            .background(toast.backgroundColor)
            .cornerRadius(toast.cornerRadius)
            .shadow(radius: 10)
            .multilineTextAlignment(.center)
            .padding(.horizontal, 20)
    }
}
