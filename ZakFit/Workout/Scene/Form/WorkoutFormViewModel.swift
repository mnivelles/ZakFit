//
//  WorkoutFormViewModel.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 29/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

@Observable
final class WorkoutFormViewModel {
  
  var physicalActivity: PhysicalActivity
  var dateTime: Date
  var durationInMinutes: UInt16
  var energyBurnedInKilocalories: UInt16
  
  var warningMessage: String?
  var isLoading: Bool
  
  private let userStore: UserStore
  private let close: () -> Void
  private let workoutClient: WorkoutAPI.Client
  
  init(userStore: UserStore,
       close: @escaping () -> Void) {
    self.physicalActivity = ActivityCategory.allCases.first?.activities.first ?? .cycling
    self.dateTime = .now
    self.durationInMinutes = 1
    self.energyBurnedInKilocalories = 0
    
    self.warningMessage = nil
    self.isLoading = false
    
    self.userStore = userStore
    self.close = close
    self.workoutClient = .init()
  }
  
  func closeForm() {
    close()
  }
  
  func createWorkout() {
    warningMessage = nil
    isLoading = true
    
    defer {
      isLoading = false
    }
    
    guard let token = userStore.token else {
      warningMessage = "Tu n'es pas connecté. Tu ne peux pas créer d'activité._PLC"
      return
    }
    
    let energyBurned: UInt16? = if energyBurnedInKilocalories < 1 {
      nil
    } else {
      energyBurnedInKilocalories
    }
    
    let payload = WorkoutAPI.WorkoutRequest(
      physicalActivity: physicalActivity,
      dateTime: dateTime,
      durationInMinutes: durationInMinutes,
      energyBurnedInKilocalories: energyBurned
    )
    
    Task {
      do {
        try await workoutClient.create(payload,
                                       token: token)
        
        close()
      } catch {
        warningMessage = error.localizedDescription
      }
    }
  }
}
