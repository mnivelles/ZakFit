//
//  WorkoutListViewModel.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 26/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

@Observable
@MainActor
final class WorkoutListViewModel {
  
  var isFilterPresented: Bool
  private(set) var filter: WorkoutListScene.Filter
  
  private var source: [WorkoutAPI.WorkoutResponse]
  
  var errorMessage: String?
  private let workoutClient: WorkoutAPI.Client
  
  init() {
    self.filter = .init()
    self.isFilterPresented = false
    self.source = []
    self.errorMessage = nil
    self.workoutClient = .init()
  }
  
  var workouts: [Workout] {
    source.map { $0.toModel() }
  }
  
  func fetchWorkouts(filter newFilter: WorkoutListScene.Filter? = nil) async {
    errorMessage = nil
    do {
      source = try await workoutClient.fetchAll(
        filter: newFilter,
        token: "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJzdWJqZWN0IjoiMjg4MjhEREQtNDEwNi00MTM1LUE3NkItOEZBNDI0QjdBMUFFIiwiZXhwaXJhdGlvbiI6MTc5ODAzMDI2Ni41MTYzODV9.tR3xFBA3RRAjDaQGOYpH3NEY86VugfuhPgexcHizWls")
    } catch {
      errorMessage = error.localizedDescription
    }
  }
  
  func openFilter() {
    isFilterPresented = true
  }
  
  func refetchWorkouts(filter newFilter: WorkoutListScene.Filter) {
    self.filter = newFilter
    
    Task {
      await fetchWorkouts(filter: newFilter)
    }
  }
}
