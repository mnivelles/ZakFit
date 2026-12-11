//
//  AuthMessageWithAction.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 20/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct AuthMessageWithAction: View {
  let message: String
  let actionMessage: String
  let action: () -> Void
  
  init(message: String,
       actionMessage: String,
       action: @escaping () -> Void) {
    self.message = message
    self.actionMessage = actionMessage
    self.action = action
  }
  
  init(message: LocalizedStringResource,
       actionMessage: LocalizedStringResource,
       action: @escaping () -> Void) {
    self.message = String(localized: message)
    self.actionMessage = String(localized: actionMessage)
    self.action = action
  }
  
  var body: some View {
    HStack(alignment: .center, spacing: Styles.horizontalSpacing) {
      Text(message)
        .font(Styles.messageFont)
        .foregroundStyle(Styles.messageColor)
      
      Button(action: action) {
        Text(actionMessage)
          .font(Styles.actionFont)
          .foregroundStyle(Styles.actionColor)
          .contentShape(.rect)
      }
      .buttonStyle(.plain)
    }
  }
}

fileprivate enum Styles {
  static let horizontalSpacing = AppToken.Primitive.spacing2
  
  static let messageFont: Font = .system(.subheadline,
                                         weight: .regular)
  static let messageColor: Color = .primary
  
  static let actionFont: Font = .system(.subheadline,
                                        weight: .semibold)
  static let actionColor = AppColor.accent
}

#Preview {
  AuthMessageWithAction(message: "Ea nulla qui praesentium",
                        actionMessage: "Necessitatibus",
                        action: {})
}
