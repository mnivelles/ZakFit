//
//  AppImage.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 20/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

enum AppImage {
  
  enum Icon {
    case close
    case back
    case formBack
    case passwordRuleIsValid
    
    var systemName: String {
      switch self {
      case .close:
        "xmark"
      case .back:
        "chevron.left"
      case .formBack:
        "arrow.left"
      case .passwordRuleIsValid:
        "checkmark"
      }
    }
    
    var image: Image {
      Image(systemName: systemName)
    }
  }
}
