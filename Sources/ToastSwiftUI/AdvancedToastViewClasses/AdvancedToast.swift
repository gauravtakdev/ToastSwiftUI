//
//  AdvancedToast.swift
//  ToastSwiftUI
//
//  Created by Gaurav Tak on 09/11/25.
//


import SwiftUI

public struct AdvancedToast: Equatable {
    public static func == (lhs: AdvancedToast, rhs: AdvancedToast) -> Bool {
        return lhs.title == rhs.title && lhs.message == rhs.message && lhs.type == rhs.type
    }
    
    var type: AdvancedToastStyle
    var title: String
    var message: String
    var duration: Double = .greatestFiniteMagnitude
    var buttonTitle: String = "Dismiss"
    var onRightButtonTapped: (() -> Void)?
}
