//
//  Toast.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 24/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct Toast: View {
  let kind: Kind
  let message: String
  
  enum Kind {
    case success
    case warning
    case error
    case info
    
    var icon: Image {
      switch self {
      case .success:
        AppImage.Icon.toastSuccess.image
      case .warning:
        AppImage.Icon.toastWarning.image
      case .error:
        AppImage.Icon.toastError.image
      case .info:
        AppImage.Icon.toastInfo.image
      }
    }
    
    var iconColor: Color {
      switch self {
      case .success, .warning, .error:
          foreground
      case .info:
        AppColor.info
      }
    }
    
    var background: Color {
      switch self {
      case .success:
        AppColor.success
      case .warning:
        AppColor.warning
      case .error:
        AppColor.destructive
      case .info:
        Color(uiColor: .systemBackground)
      }
    }
    
    var foreground: Color {
      switch self {
      case .success, .warning, .error:
          .white
      case .info:
        Color.primary
      }
    }
    
    var border: Color {
      switch self {
      case .success, .warning, .error:
          .clear
      case .info:
        Color(uiColor: .systemGray4)
      }
    }
  }
  
  var body: some View {
    HStack(spacing: Styles.spacing) {
      kind.icon
        .font(Styles.iconFont)
        .foregroundStyle(kind.iconColor)
      
      Text(message)
        .font(Styles.messageFont)
        .multilineTextAlignment(.leading)
    }
    .foregroundStyle(kind.foreground)
    .padding(.horizontal, Styles.horizontalPadding)
    .padding(.vertical, Styles.verticalPadding)
    .background(kind.background, in: Styles.shape)
    .overlay {
      Styles.shape
        .strokeBorder(kind.border,
                      lineWidth: Styles.borderWidth)
    }
  }
}

extension Toast {
  static func success(_ message: LocalizedStringResource) -> Toast {
    Toast(kind: .success,
          message: String(localized: message))
  }
  
  static func success(_ message: String) -> Toast {
    Toast(kind: .success,
          message: message)
  }

  static func warning(_ message: LocalizedStringResource) -> Toast {
    Toast(kind: .warning,
          message: String(localized: message))
  }
  
  static func warning(_ message: String) -> Toast {
    Toast(kind: .warning,
          message: message)
  }
  
  static func error(_ message: LocalizedStringResource) -> Toast {
    Toast(kind: .error,
          message: String(localized: message))
  }
  
  static func error(_ message: String) -> Toast {
    Toast(kind: .error,
          message: message)
  }
  
  static func info(_ message: LocalizedStringResource) -> Toast {
    Toast(kind: .info,
          message: String(localized: message))
  }
  
  static func info(_ message: String) -> Toast {
    Toast(kind: .info,
          message: message)
  }
}

fileprivate enum Styles {
  static let cornerRadius = AppToken.Primitive.radius2xl
  static let shape = RoundedRectangle(cornerRadius: cornerRadius)
  
  static let spacing = AppToken.Primitive.spacing3
  static let horizontalPadding = AppToken.Primitive.padding5
  static let verticalPadding = AppToken.Primitive.padding3
  
  static let borderWidth: Double = 1
  
  static let iconFont: Font = .system(size: 24,
                                      weight: .medium)
  static let messageFont: Font = .system(size: 17,
                                         weight: .medium)
}

#Preview {
  VStack(spacing: 32) {
    Toast.success("Adipisci porro quia aliquid consequatur.")
    
    Toast.warning("Numquam repudiandae cillum laboris officia mollitia cupiditate modi.")
    
    Toast.error("Nulla voluptatem perferendis nulla ut et sed non.")
    
    Toast
      .info("Ex possimus culpa tempora accusantium doloribus debitis sed asperiores et non assumenda animi.")
  }
  .padding()
}
