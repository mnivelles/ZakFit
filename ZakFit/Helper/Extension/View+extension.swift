//
//  View+extension.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 21/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

extension View {
  @ViewBuilder
  func `if`(_ condition: @autoclosure () -> Bool,
            transform: (Self) -> some View) -> some View {
    if condition() {
      transform(self)
    } else {
      self
    }
  }
  
  @ViewBuilder
  func `if`(_ condition: @autoclosure () -> Bool,
            then transform: (Self) -> some View,
            else elseTransform: (Self) -> some View) -> some View {
    if condition() {
      transform(self)
    } else {
      elseTransform(self)
    }
  }
}

extension View {
  func hideKeyboard() {
    UIApplication.shared.sendAction(
      #selector(UIResponder.resignFirstResponder),
      to: nil,
      from: nil,
      for: nil
    )
  }
}
