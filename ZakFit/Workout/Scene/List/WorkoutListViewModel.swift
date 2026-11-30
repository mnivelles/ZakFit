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
  
  var isCreateWorkoutPresented: Bool
  
  private var source: [WorkoutAPI.WorkoutResponse]
  
  var warningMessage: String?
  private let workoutClient: WorkoutAPI.Client
  
  private let userStore: UserStore
  
  init(userStore: UserStore) {
    self.filter = .init()
    self.isFilterPresented = false
    
    self.isCreateWorkoutPresented = false
    
    self.source = []
    self.warningMessage = nil
    self.workoutClient = .init()
    
    self.userStore = userStore
  }
  
  var isLoggedIn: Bool {
    userStore.hasToken
  }
  
  var workouts: [Workout] {
    source.map { $0.toModel() }
  }
  
  func fetchWorkouts(filter newFilter: WorkoutListScene.Filter? = nil) async {
    warningMessage = nil
    source = []
    
    guard let token = userStore.token else {
      warningMessage = "Tu n'es pas connecté. Tu ne peux pas créer d'activité._PLC"
      return
    }
    
    do {
      source = try await workoutClient.fetchAll(
        filter: newFilter,
        token: token)
    } catch {
      warningMessage = error.localizedDescription
    }
  }
  
  func openFilter() {
    isFilterPresented = true
  }
  
  func refetchWorkouts(filter newFilter: WorkoutListScene.Filter? = nil) {
    if let newFilter {
      self.filter = newFilter
    }
    
    Task {
      await fetchWorkouts(filter: filter)
    }
  }
  
  func openCreateWorkout() {
    isCreateWorkoutPresented = true
  }
}
