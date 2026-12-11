//
//  GoalListViewModel.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 05/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

@Observable
final class GoalListViewModel {
  
  var dailyCalorieGoal: DailyCalorieGoalAPI.DailyCalorieGoalResponse?
  var dailyMacronutrientGoals: [DailyMacronutrientGoalAPI.DailyMacronutrientGoalResponse]
  var physicalActivityGoals: [PhysicalActivityGoalAPI.PhysicalActivityGoalResponse]
  
  var isCreateDailyCalorieGoalPresented: Bool
  var isCreateDailyMacronutrientGoalPresented: Bool
  var isCreatePhysicalActivityGoalPresented: Bool
  
  var warningMessage: String?
  
  private var user: User?
  
  private let userStore: UserStore
  
  private let userClient: UserAPI.Client
  private let dailyCalorieGoalClient: DailyCalorieGoalAPI.Client
  private let dailyMacronutrientGoalClient: DailyMacronutrientGoalAPI.Client
  private let physicalActivityGoalClient: PhysicalActivityGoalAPI.Client
  
  init(userStore: UserStore) {
    self.dailyCalorieGoal = nil
    self.dailyMacronutrientGoals = []
    self.physicalActivityGoals = []
    
    self.isCreateDailyCalorieGoalPresented = false
    self.isCreateDailyMacronutrientGoalPresented = false
    self.isCreatePhysicalActivityGoalPresented = false
    self.warningMessage = nil
    
    self.user = nil
    self.userStore = userStore
    
    self.userClient = .init()
    self.dailyCalorieGoalClient = .init()
    self.dailyMacronutrientGoalClient = .init()
    self.physicalActivityGoalClient = .init()
  }
  
  var hasUser: Bool {
    user != nil
  }
  
  func openCreateDailyCalorieGoal() {
    isCreateDailyCalorieGoalPresented = true
  }
  
  func openCreateDailyMacronutrientGoal() {
    isCreateDailyMacronutrientGoalPresented = true
  }
  
  func openCreatePhysicalActivityGoal() {
    isCreatePhysicalActivityGoalPresented = true
  }
  
  func fetchAllGoals() async {
    await fetchUser()
    
    async let calorieGoal: Void = fetchDailyCalorieGoal()
    async let macronutrientGoals: Void = fetchDailyMacronutrientGoals()
    async let physicalActivityGoals: Void = fetchPhysicalActivityGoals()
    
    _ = await (calorieGoal, macronutrientGoals, physicalActivityGoals)
  }
  
  func fetchDailyCalorieGoal() async {
    dailyCalorieGoal = nil
    
    guard let token = userStore.token else {
      return
    }
    
    do {
      dailyCalorieGoal = try await dailyCalorieGoalClient.fetchGoal(token: token)
    } catch {
    }
  }
  
  func fetchUser() async {
    user = nil
    
    guard let token = userStore.token else {
      return
    }
    
    do {
      let response = try await userClient.fetchOne(token: token)
      user = response.toModel()
    } catch {
      user = nil
    }
  }
  
  func getDailyGoalKilocalories() -> UInt16? {
    guard let user else {
      return nil
    }
    
    guard let dailyCalorieGoal else {
      return nil
    }
    
    switch dailyCalorieGoal.category {
    case .automatic:
      guard let activityLevel = dailyCalorieGoal.physicalActivityLevel else {
        return nil
      }
      
      guard let kcal = try? DailyCaloriesCalculator.dailyCalories(
        gender: user.personGender,
        age: user.age,
        massKg: Double(user.massInKilograms),
        heightCm: Double(user.heightInCentimeters),
        activityLevel: activityLevel).rounded() else {
        return nil
      }
      
      guard kcal < Double(UInt16.max) else {
        return nil
      }
      
      return UInt16(kcal)
    case .custom:
      return dailyCalorieGoal.customEnergyInKilocalories
    }
  }
  
  func getCurrentKilocalories() -> UInt16 {
    guard user != nil else {
      return 0
    }
    
    guard let dailyCalorieGoal else {
      return 0
    }
    
    return dailyCalorieGoal.currentValue ?? 0
  }
  
  func deleteDailyCalorieGoal() {
    Task {
      guard let token = userStore.token else {
        return
      }
      
      do {
        try await dailyCalorieGoalClient.delete(token: token)
        dailyCalorieGoal = nil
      } catch {
        warningMessage = "L'objectif de calorie quotiden n'a pas pu être supprimé"
      }
    }
  }
  
  func fetchDailyMacronutrientGoals() async {
    dailyMacronutrientGoals = []
    
    guard let token = userStore.token else {
      return
    }
    
    do {
      dailyMacronutrientGoals = try await dailyMacronutrientGoalClient.fetchAll(token: token)
    } catch {
    }
  }
  
  func deleteDailyMacronutrientGoal(category: DailyMacronutrientGoal.Category) {
    Task {
      guard let token = userStore.token else {
        return
      }
      
      do {
        try await dailyMacronutrientGoalClient.delete(category: category,
                                                      token: token)
        
        await fetchDailyMacronutrientGoals()
      } catch {
        warningMessage = error.localizedDescription
      }
    }
  }
  
  func fetchPhysicalActivityGoals() async {
    physicalActivityGoals = []
    
    guard let token = userStore.token else {
      return
    }
    
    do {
      physicalActivityGoals = try await physicalActivityGoalClient.fetchAll(token: token)
    } catch {
    }
  }
  
  func deletePhysicalActivityGoal(id: UUID) {
    Task {
      guard let token = userStore.token else {
        return
      }
      
      do {
        try await physicalActivityGoalClient.delete(id: id,
                                                    token: token)
        
        await fetchPhysicalActivityGoals()
      } catch {
        warningMessage = error.localizedDescription
      }
    }
  }
}
