//
//  GlassIconButton.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 22/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct GlassIconButton: View {
  private let icon: Image
  private let action: () -> Void
  private let animation: Animation
  
  init(icon: Image,
       animation: Animation = .snappy,
       action: @escaping () -> Void) {
    self.icon = icon
    self.animation = animation
    self.action = action
  }
  
  init(name: String,
       animation: Animation = .snappy,
       action: @escaping () -> Void) {
    self.icon = Image(systemName: name)
    self.animation = animation
    self.action = action
  }
  
  var body: some View {
    Button(action: action) {
      icon
        .font(Styles.iconFont)
        .frame(width: Styles.size,
               height: Styles.size)
        .contentTransition(.symbolEffect(.replace))
        .animation(animation, value: icon)
    }
    .buttonStyle(.glass)
    .buttonBorderShape(.circle)
  }
}

fileprivate enum Styles {
  static let size: Double = 30
  
  static let iconFont: Font = .system(size: 22,
                                      weight: .regular)
}
