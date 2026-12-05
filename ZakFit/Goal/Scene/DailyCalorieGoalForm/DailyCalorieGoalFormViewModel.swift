//
//  DailyCalorieGoalFormViewModel.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 04/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

@Observable
final class DailyCalorieGoalFormViewModel {
  
  var category: DailyCalorieGoal.Category
  var activityLevel: PhysicalActivityLevel
  
  var customKilocalories: UInt16
  
  var warningMessage: String?
  var isLoading: Bool
  
  private var user: User?
  
  private let userStore: UserStore
  private let close: () -> Void
  private let userClient: UserAPI.Client
  private let goalClient: DailyCalorieGoalAPI.Client
  
  init(userStore: UserStore,
       close: @escaping () -> Void) {
    self.category = .automatic
    
    self.activityLevel = .sedentary
    
    self.customKilocalories = Constraints.CalorieGoal.EnergyInKilocalories.min
    
    self.warningMessage = nil
    self.isLoading = false
    
    self.user = nil
    
    self.userStore = userStore
    self.close = close
    self.userClient = .init()
    self.goalClient = .init()
    
    Task {
      await fetchUser()
    }
  }
  
  func closeForm() {
    close()
  }
  
  var autoKilocalories: UInt16 {
    guard let user else {
      return 0
    }
    
    warningMessage = nil
    
    do {
      let result = try DailyCaloriesCalculator.dailyCalories(
        gender: user.personGender,
        age: user.age,
        massKg: Double(user.massInKilograms),
        heightCm: Double(user.heightInCentimeters),
        activityLevel: activityLevel
      ).rounded(.up)
      
      guard result < Double(UInt16.max) else {
        return 0
      }
      
      return UInt16(result)
    } catch {
      warningMessage = error.localizedDescription
      
      return 0
    }
  }
  
  func createCalorieGoal() {
    warningMessage = nil
    isLoading = true
    
    defer {
      isLoading = false
    }
    
    guard let token = userStore.token else {
      warningMessage = "Tu n'es pas connecté._PLC"
      return
    }
    
    let payload = DailyCalorieGoalAPI.DailyCalorieGoalRequest(
      category: category,
      physicalActivityLevel: activityLevel,
      customEnergyInKilocalories: customKilocalories
    )
    
    Task {
      do {
        try await goalClient.create(payload,
                                    token: token)
        
        close()
      } catch {
        warningMessage = error.localizedDescription
      }
    }
  }
  
  private func fetchUser() async {
    warningMessage = nil
    user = nil
    
    guard let token = userStore.token else {
      return
    }
    
    do {
      let response = try await userClient.fetchOne(token: token)
      user = response.toModel()
    } catch {
      user = nil
      warningMessage = error.localizedDescription
    }
  }
}
