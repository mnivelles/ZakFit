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
  var physicalActivityGoals: [PhysicalActivityGoalAPI.PhysicalActivityGoalResponse]
  
  var isCreateDailyCalorieGoalPresented: Bool
  var isCreatePhysicalActivityGoalPresented: Bool
  
  var warningMessage: String?
  
  private var user: User?
  
  private let userStore: UserStore
  
  private let userClient: UserAPI.Client
  private let dailyGoalCalorieClient: DailyCalorieGoalAPI.Client
  private let physicalActivityGoalClient: PhysicalActivityGoalAPI.Client
  
  init(userStore: UserStore) {
    self.dailyCalorieGoal = nil
    self.physicalActivityGoals = []
    
    self.isCreateDailyCalorieGoalPresented = false
    self.isCreatePhysicalActivityGoalPresented = false
    self.warningMessage = nil
    
    self.user = nil
    self.userStore = userStore
    
    self.userClient = .init()
    self.dailyGoalCalorieClient = .init()
    self.physicalActivityGoalClient = .init()
  }
  
  var hasUser: Bool {
    user != nil
  }
  
  func openCreateDailyCalorieGoal() {
    isCreateDailyCalorieGoalPresented = true
  }
  
  func openCreatePhysicalActivityGoal() {
    isCreatePhysicalActivityGoalPresented = true
  }
  
  func fetchDailyCalorieGoal() async {
    dailyCalorieGoal = nil
    
    guard let token = userStore.token else {
      return
    }
    
    do {
      dailyCalorieGoal = try await dailyGoalCalorieClient.fetchGoal(token: token)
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
        activityLevel: activityLevel).rounded(.up) else {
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
    guard let user else {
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
        try await dailyGoalCalorieClient.delete(token: token)
        dailyCalorieGoal = nil
      } catch {
        warningMessage = "L'objectif de calorie quotiden n'a pas pu être supprimé_PLC"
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
  
  func deletePhysicakActivityGoal(id: UUID) {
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
