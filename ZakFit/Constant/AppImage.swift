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
    case delete
    case add
    case close
    case back
    case next
    case pickerIndicator
    case formBack
    case passwordRuleIsValid
    case toastSuccess
    case toastWarning
    case toastError
    case toastInfo
    case pickerIsOn
    case filter
    case reset
    case addWorkout
    case addMeal
    case editProfile
    case notLoggedIn
    case editEmail
    case editPassword
    case editUserProfile
    case addSearchFoodItem
    case tabSummary
    case tabWorkout
    case tabMeal
    case tabGoal
    case tabProfile
    case goalTrainingFrequency
    case goalBurnedCalories
    case goalSessionDuration
    case summaryCalorie
    case summaryWorkout
    case summaryMeal
    case summaryWeek
    case summaryMonth
    
    var systemName: String {
      switch self {
      case .delete:
        "trash"
      case .add:
        "plus"
      case .close:
        "xmark"
      case .back:
        "chevron.left"
      case .next:
        "chevron.right"
      case .pickerIndicator:
        "chevron.up.chevron.down"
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
      case .addWorkout:
        "plus"
      case .addMeal:
        "plus"
      case .editProfile:
        "pencil.line"
      case .notLoggedIn:
        "person.fill.xmark"
      case .editEmail:
        "envelope"
      case .editPassword:
        "lock"
      case .editUserProfile:
        "person.crop.circle"
      case .addSearchFoodItem:
        "plus.circle.fill"
      case .tabSummary:
        "chart.line.text.clipboard"
      case .tabWorkout:
        "figure.run"
      case .tabMeal:
        "fork.knife"
      case .tabGoal:
        "dot.scope"
      case .tabProfile:
        "person.crop.circle"
      case .goalTrainingFrequency:
        "calendar"
      case .goalBurnedCalories:
        "flame"
      case .goalSessionDuration:
        "stopwatch"
      case .summaryCalorie:
        "flame.fill"
      case .summaryWorkout:
        "figure.run"
      case .summaryMeal:
        "fork.knife"
      case .summaryWeek:
        "calendar"
      case .summaryMonth:
        "calendar"

      }
    }
    
    var image: Image {
      Image(systemName: systemName)
    }
  }
}
