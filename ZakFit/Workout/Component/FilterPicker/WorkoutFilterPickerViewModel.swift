//
//  WorkoutFilterPickerViewModel.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 26/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

@Observable
final class WorkoutFilterPickerViewModel {
  
  var sort: WorkoutListScene.Sort?
  
  var hasPhysicalActivity: Bool
  var physicalActivity: PhysicalActivity
  
  var hasMinimumDurationInMinutes: Bool
  var minimumDurationInMinutes: UInt16
  
  var hasFromDateTime: Bool
  var fromDateTime: Date
  
  var hasToDateTime: Bool
  var toDateTime: Date
  
  private let onComplete: (WorkoutListScene.Filter) -> Void
  
  init(filter: WorkoutListScene.Filter,
       onComplete: @escaping (WorkoutListScene.Filter) -> Void) {
    self.sort = filter.sort
    
    self.hasPhysicalActivity = filter.physicalActivity != nil
    self.physicalActivity = filter.physicalActivity
    ?? ActivityCategory.allCases.first?.activities.first
    ?? .cycling
    
    self.hasMinimumDurationInMinutes = filter.minimumDurationInMinutes != nil
    self.minimumDurationInMinutes = filter.minimumDurationInMinutes ?? Constraints.Workout.DurationInMinutes.min
    
    self.hasFromDateTime = filter.fromDateTime != nil
    self.fromDateTime = filter.fromDateTime ?? .now
    
    self.hasToDateTime = filter.toDateTime != nil
    self.toDateTime = filter.toDateTime ?? .now
    
    self.onComplete = onComplete
  }
  
  func reset() {
    self.sort = nil
    
    self.hasPhysicalActivity = false
    self.physicalActivity = ActivityCategory.allCases.first?.activities.first ?? .cycling
    
    self.hasMinimumDurationInMinutes = false
    self.minimumDurationInMinutes = 1
    
    self.hasFromDateTime = false
    self.fromDateTime = .now
    
    self.hasToDateTime = false
    self.toDateTime = .now
  }
  
  func complete() {
    let activity: PhysicalActivity? = if hasPhysicalActivity {
      physicalActivity
    } else {
      nil
    }
    
    let duration: UInt16? = if hasMinimumDurationInMinutes {
      minimumDurationInMinutes
    } else {
      nil
    }
    
    let from: Date? = if hasFromDateTime {
      fromDateTime
    } else {
      nil
    }
    
    let to: Date? = if hasToDateTime {
      toDateTime
    } else {
      nil
    }
    
    let filter = WorkoutListScene.Filter(
      sort: sort,
      physicalActivity: activity,
      minimumDurationInMinutes: duration,
      fromDateTime: from,
      toDateTime: to
    )
    
    onComplete(filter)
  }
}
