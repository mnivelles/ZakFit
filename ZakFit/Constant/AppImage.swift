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
    case toastSuccess
    case toastWarning
    case toastError
    case toastInfo
    case pickerIsOn
    case filter
    case reset
    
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
      case .toastSuccess:
        "checkmark.circle.fill"
      case .toastWarning:
        "exclamationmark.triangle.fill"
      case .toastError:
        "exclamationmark.octagon.fill"
      case .toastInfo:
        "info.circle.fill"
      case .pickerIsOn:
        "checkmark"
      case .filter:
        "line.3.horizontal.decrease"
      case .reset:
        "arrow.counterclockwise"
      }
    }
    
    var image: Image {
      Image(systemName: systemName)
    }
  }
}
