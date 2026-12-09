//
//  DailyMacronutrientGoalFormViewModel.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 09/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

@Observable
final class DailyMacronutrientGoalFormViewModel {
  
  var category: DailyMacronutrientGoal.Category
  var massInGrams: UInt16
  
  var warningMessage: String?
  var isLoading: Bool
  
  private let userStore: UserStore
  private let close: () -> Void
  private let goalClient: DailyMacronutrientGoalAPI.Client
  
  init(userStore: UserStore,
       close: @escaping () -> Void) {
    self.category = .carbohydrates
    self.massInGrams = Constraints.MacronutrientGoal.MassInGrams.base
    
    self.warningMessage = nil
    self.isLoading = false
    
    self.userStore = userStore
    self.close = close
    self.goalClient = .init()
  }
  
  var massInGramsString: String {
    let measurement = Measurement(value: Double(massInGrams),
                                  unit: UnitMass.grams)
    return measurement.formatted(.measurement(width: .abbreviated,
                                              usage: .asProvided))
  }
  
  var massInGramsStep: UInt16.Stride {
    if massInGrams < 500 {
      Constraints.MacronutrientGoal.MassInGrams.stepUnder500
    } else if massInGrams < 1_000 {
      Constraints.MacronutrientGoal.MassInGrams.stepUnder1_000
    } else {
      Constraints.MacronutrientGoal.MassInGrams.stepMax
    }
  }
  
  func closeForm() {
    close()
  }
  
  func saveGoal() {
    warningMessage = nil
    isLoading = true
    
    defer {
      isLoading = false
    }
    
    guard let token = userStore.token else {
      warningMessage = "Tu n'es pas connecté._PLC"
      return
    }
    
    let payload = DailyMacronutrientGoalAPI.DailyMacronutrientGoalRequest(
      category: category,
      massInGrams: massInGrams
    )
    
    Task {
      do {
        try await goalClient.save(payload,
                                  token: token)
        
        close()
      } catch {
        warningMessage = error.localizedDescription
      }
    }
  }
}
