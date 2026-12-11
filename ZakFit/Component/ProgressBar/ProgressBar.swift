//
//  ProgressBar.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 08/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

struct ProgressBar: View {
  private let value: Double
  private let height: Double
  private let foregroundColor: Color
  private let backgroundColor: Color
  
  init(value: Double,
       height: Double = 8,
       foregroundColor: Color = Styles.foregroundColor,
       backgroundColor: Color = Styles.backgroundColor) {
    self.value = value
    self.height = height
    self.foregroundColor = foregroundColor
    self.backgroundColor = backgroundColor
  }
  
  init(current: Double,
       total: Double,
       height: Double = 8,
       foregroundColor: Color = Styles.foregroundColor,
       backgroundColor: Color = Styles.backgroundColor) {
    self.height = height
    self.foregroundColor = foregroundColor
    self.backgroundColor = backgroundColor
    
    guard total > 0 else {
      self.value = 0
      return
    }
    
    self.value = current / total
  }
  
  private var clampedValue: Double {
    min(max(value, 0.0), 1.0)
  }
  
  var body: some View {
    GeometryReader { geometry in
      ZStack(alignment: .leading) {
        Capsule()
          .fill(backgroundColor)
        
        Capsule()
          .fill(foregroundColor)
          .frame(width: geometry.size.width * clampedValue)
          .animation(.smooth, value: clampedValue)
      }
    }
    .frame(height: height)
  }
}

fileprivate enum Styles {
  
  static let foregroundColor: Color = AppColor.accent
  static let backgroundColor: Color = .init(uiColor: .systemGray4)
}

