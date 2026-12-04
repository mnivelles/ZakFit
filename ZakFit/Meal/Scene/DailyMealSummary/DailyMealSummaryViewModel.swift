//
//  DailyMealSummaryViewModel.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 03/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

@Observable
final class DailyMealSummaryViewModel {
  
  var isMealFormPresented: Bool
  
  var targetDate: Date?
  
  private(set) var days: [MealAPI.DayMealSummaryResponse]
  
  var warningMessage: String?
  private let mealClient: MealAPI.Client
  
  private let userStore: UserStore
  
  init(userStore: UserStore) {
    self.isMealFormPresented = false
    
    self.targetDate = nil
    
    self.days = []
    self.warningMessage = nil
    self.mealClient = .init()
    
    self.userStore = userStore
  }
  
  var isLoggedIn: Bool {
    userStore.hasToken
  }
  
  func fetchDays() async {
    warningMessage = nil
    days = []
    
    guard let token = userStore.token else {
      warningMessage = "Tu n'es pas connecté._PLC"
      return
    }
    
    do {
      days = try await mealClient.fetchDayMealSummaries(
        token: token
      )
    } catch {
      warningMessage = error.localizedDescription
    }
  }
  
  func refetchDays() {
    Task {
      await fetchDays()
    }
  }
  
  func openMealForm() {
    isMealFormPresented = true
  }
  
  func openDay(date: Date) {
    targetDate = date
  }
}
