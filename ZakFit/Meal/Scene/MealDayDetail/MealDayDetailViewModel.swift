//
//  MealDayDetailViewModel.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 04/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

@Observable
final class MealDayDetailViewModel {
  
  var targetMealID: UUID?
  
  private(set) var day: MealAPI.DayMealSummaryResponse?
  private(set) var meals: [MealAPI.MealSummaryResponse]
  
  var warningMessage: String?
  private let mealClient: MealAPI.Client
  
  private let date: Date
  private let userStore: UserStore
  
  init(date: Date, userStore: UserStore) {
    self.targetMealID = nil
    
    self.day = nil
    self.meals = []
    
    self.warningMessage = nil
    self.mealClient = .init()
    
    self.date = date
    self.userStore = userStore
  }

  func fetchDay() async {
    day = nil
    
    guard let token = userStore.token else {
      return
    }
    
    do {
      day = try await mealClient.fetchDayMealSummary(
        date: date,
        token: token
      )
    } catch {
    }
  }
  
  func fetchMeals() async {
    warningMessage = nil
    meals = []
    
    guard let token = userStore.token else {
      warningMessage = "Tu n'es pas connecté._PLC"
      return
    }
    
    do {
      meals = try await mealClient.fetchMealSummaries(
        date: date,
        token: token
      )
    } catch {
      warningMessage = error.localizedDescription
    }
  }
  
  func openMeal(id: UUID) {
    targetMealID = id
  }
}
