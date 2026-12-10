//
//  SummaryViewModel.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 10/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

@Observable
final class SummaryViewModel {
  
  var period: Period
  
  var weeks: [StatsAPI.WeeklyStatsResponse]
  var selectedWeekIndex: Int
  var maxWeekDailyCalories: UInt
  
  var months: [StatsAPI.MonthlyStatsResponse]
  var selectedMonthIndex: Int
  var maxMonthDailyCalories: UInt
  
  var warningMessage: String?
  private let statsClient: StatsAPI.Client
  
  private let userStore: UserStore
  
  enum Period: String, Identifiable, CaseIterable {
    case week
    case month
    
    var id: String {
      rawValue
    }
    
    var name: String {
      switch self {
      case .week:
        "Semaine"
      case .month:
        "Mois"
      }
    }
  }
  
  init(userStore: UserStore) {
    self.period = .week
    
    self.weeks = []
    self.selectedWeekIndex = 0
    self.maxWeekDailyCalories = 0
    
    self.months = []
    self.selectedMonthIndex = 0
    self.maxMonthDailyCalories = 0
    
    self.warningMessage = nil
    self.statsClient = .init()
    
    self.userStore = userStore
  }
  
  var currentWeek: StatsAPI.WeeklyStatsResponse? {
    guard weeks.indices.contains(selectedWeekIndex) else {
      return nil
    }
    
    return weeks[selectedWeekIndex]
  }
  
  var canGoToPreviousWeek: Bool {
    selectedWeekIndex > 0
  }
  
  var canGoToNextWeek: Bool {
    selectedWeekIndex < weeks.count - 1
  }
  
  func selectPreviousWeek() {
    guard canGoToPreviousWeek else {
      return
    }
    
    selectedWeekIndex -= 1
  }
  
  func selectNextWeek() {
    guard canGoToNextWeek else {
      return
    }
    
    selectedWeekIndex += 1
  }
  
  var currentMonth: StatsAPI.MonthlyStatsResponse? {
    guard months.indices.contains(selectedMonthIndex) else {
      return nil
    }
    
    return months[selectedMonthIndex]
  }
  
  var canGoToPreviousMonth: Bool {
    selectedMonthIndex > 0
  }
  
  var canGoToNextMonth: Bool {
    selectedMonthIndex < months.count - 1
  }
  
  func selectPreviousMonth() {
    guard canGoToPreviousMonth else {
      return
    }
    
    selectedMonthIndex -= 1
  }
  
  func selectNextMonth() {
    guard canGoToNextMonth else {
      return
    }
    
    selectedMonthIndex += 1
  }
  
  func fetchAll() async {
    warningMessage = nil
    weeks = []
    selectedWeekIndex = 0
    months = []
    selectedMonthIndex = 0
    
    guard let token = userStore.token else {
      warningMessage = "Tu n'es pas connecté."
      return
    }
    
    async let fetchedWeeks = statsClient.fetchWeeklyStats(token: token)
    async let fetchedMonths = statsClient.fetchMonthlyStats(token: token)
    
    do {
      let (weeksResult, monthsResult) = try await (fetchedWeeks, fetchedMonths)
      self.weeks = weeksResult
      self.selectedWeekIndex = max(0, weeksResult.count - 1)
      self.maxWeekDailyCalories = weeks.flatMap(\.dailyCaloriesBurned).max() ?? 0
      
      self.months = monthsResult
      self.selectedMonthIndex = max(0, monthsResult.count - 1)
      self.maxMonthDailyCalories = months.flatMap(\.dailyCaloriesBurned).max() ?? 0
    } catch {
      warningMessage = error.localizedDescription
    }
  }
}
