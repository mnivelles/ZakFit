//
//  AuthFieldErrorMessages.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 20/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct AuthFieldErrorMessages: View {
  private let messages: [String]
  
  init(_ messages: [String]) {
    self.messages = messages
  }
  
  var body: some View {
    VStack(alignment: .leading,
           spacing: Styles.verticalSpacing) {
      ForEach(messages.indices, id: \.self) {
        Text(messages[$0])
          .font(Styles.messageFont)
          .foregroundStyle(Styles.messageColor)
      }
    }
  }
}

fileprivate enum Styles {
  static let verticalSpacing = AppToken.Primitive.spacing1
  
  static let messageFont: Font = .system(.footnote,
                                         weight: .medium)
  static let messageColor = AppColor.destructive
}
