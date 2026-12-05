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
  
  private let goal: DailyCalorieGoalAPI.DailyCalorieGoalResponse?
  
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
  
  init(goal: DailyCalorieGoalAPI.DailyCalorieGoalResponse?,
       userStore: UserStore,
       close: @escaping () -> Void) {
    self.goal = goal
    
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
    
    if let goal {
      self.setGoalData(goal)
    }
    
    Task {
      await fetchUser()
    }
  }
  
  var isExisting: Bool {
    goal != nil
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
        if isExisting {
          try await goalClient.update(payload,
                                      token: token)
        } else {
          try await goalClient.create(payload,
                                      token: token)
        }
        
        close()
      } catch {
        warningMessage = error.localizedDescription
      }
    }
  }
  
  func deleteCalorieGoal() {
    warningMessage = nil
    isLoading = true
    
    defer {
      isLoading = false
    }
    
    guard let token = userStore.token else {
      warningMessage = "Tu n'es pas connecté._PLC"
      return
    }
    
    Task {
      do {
        try await goalClient.delete(token: token)
        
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
  
  private func setGoalData(_ goal: DailyCalorieGoalAPI.DailyCalorieGoalResponse) {
    category = goal.category
    activityLevel = goal.physicalActivityLevel ?? .sedentary
    customKilocalories = goal.customEnergyInKilocalories ?? Constraints.CalorieGoal.EnergyInKilocalories.min
  }
}
