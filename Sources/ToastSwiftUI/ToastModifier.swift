//
//  ToastModifier.swift
//  ToastSwiftUI
//
//  Created by Gaurav Tak on 09/11/25.
//


// ToastModifier.swift
import SwiftUI

@available(iOS 14.0, *)
public struct ToastModifier: ViewModifier {
    @Binding var toast: Toast?
    
    @State private var showToast = false
    
    public func body(content: Content) -> some View {
        ZStack {
            content
            if showToast, let toast = toast {
                VStack {
                    if toast.position == .top { Spacer().frame(height: 50) }
                    if toast.position == .center { Spacer() }
                    
                    ToastView(toast: toast)
                        .transition(.opacity.combined(with: .move(edge: .top)))
                    
                    if toast.position == .bottom { Spacer().frame(height: 50) }
                }
                .frame(maxWidth: .infinity)
                .zIndex(1)
                .onAppear {
                    DispatchQueue.main.asyncAfter(deadline: .now() + toast.duration) {
                        withAnimation {
                            self.showToast = false
                            self.toast = nil
                        }
                    }
                }
            }
        }
        .onChange(of: toast) { newValue in
            if newValue != nil {
                withAnimation {
                    self.showToast = true
                }
            }
        }
    }
}

@available(iOS 14.0, *)
public extension View {
    func toast(_ toast: Binding<Toast?>) -> some View {
        self.modifier(ToastModifier(toast: toast))
    }
}
