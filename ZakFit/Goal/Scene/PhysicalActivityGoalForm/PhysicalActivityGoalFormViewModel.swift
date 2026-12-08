//
//  PhysicalActivityGoalFormViewModel.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 07/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

@Observable
final class PhysicalActivityGoalFormViewModel {
  
  var category: PhysicalActivityGoal.Category
  var physicalActivities: Set<PhysicalActivity>
  
  var trainingFrequencyPeriod: PhysicalActivityGoal.Period {
    didSet {
      if trainingFrequencyPeriod == .daily
          && trainingFrequencyValue > Constraints.PhysicalActivityGoal.TrainingFrequency.Value.maxDaily {
        trainingFrequencyValue = Constraints.PhysicalActivityGoal.TrainingFrequency.Value.maxDaily
      } else if trainingFrequencyPeriod == .weekly
          && trainingFrequencyValue > Constraints.PhysicalActivityGoal.TrainingFrequency.Value.maxWeekly {
        trainingFrequencyValue = Constraints.PhysicalActivityGoal.TrainingFrequency.Value.maxWeekly
      }
    }
  }
  var trainingFrequencyValue: UInt32
  
  var burnedCaloriesPeriod: PhysicalActivityGoal.Period {
    didSet {
      if burnedCaloriesPeriod == .session
          && burnedCaloriesValue > Constraints.PhysicalActivityGoal.BurnedCalories.Value.maxSession {
        burnedCaloriesValue = Constraints.PhysicalActivityGoal.BurnedCalories.Value.maxSession
      } else if burnedCaloriesPeriod == .daily
                  && burnedCaloriesValue > Constraints.PhysicalActivityGoal.BurnedCalories.Value.maxDaily {
        burnedCaloriesValue = Constraints.PhysicalActivityGoal.BurnedCalories.Value.maxDaily
      } else if burnedCaloriesPeriod == .weekly
                  && burnedCaloriesValue > Constraints.PhysicalActivityGoal.BurnedCalories.Value.maxWeekly {
        burnedCaloriesValue = Constraints.PhysicalActivityGoal.BurnedCalories.Value.maxWeekly
      }
    }
  }
  var burnedCaloriesValue: UInt32
  
  var sessionDurationPeriod: PhysicalActivityGoal.Period {
    didSet {
      if sessionDurationPeriod == .daily
          && sessionDurationValue > Constraints.PhysicalActivityGoal.SessionDuration.Value.maxDaily {
        sessionDurationValue = Constraints.PhysicalActivityGoal.SessionDuration.Value.maxDaily
      } else if sessionDurationPeriod == .weekly
                  && sessionDurationValue > Constraints.PhysicalActivityGoal.SessionDuration.Value.maxWeekly {
        sessionDurationValue = Constraints.PhysicalActivityGoal.SessionDuration.Value.maxWeekly
      }
    }
  }
  var sessionDurationValue: UInt32
  
  var warningMessage: String?
  var isLoading: Bool
  
  private let userStore: UserStore
  private let close: () -> Void
  private let goalClient: PhysicalActivityGoalAPI.Client
  
  init(userStore: UserStore,
       close: @escaping () -> Void) {
    self.category = .trainingFrequency
    self.physicalActivities = []
    
    self.trainingFrequencyPeriod = .daily
    self.trainingFrequencyValue = Constraints.PhysicalActivityGoal.TrainingFrequency.Value
      .base
    
    self.burnedCaloriesPeriod = .session
    self.burnedCaloriesValue = Constraints.PhysicalActivityGoal.BurnedCalories.Value.base
    
    self.sessionDurationPeriod = .daily
    self.sessionDurationValue = Constraints.PhysicalActivityGoal.SessionDuration.Value.base
    
    self.warningMessage = nil
    self.isLoading = false
    
    self.userStore = userStore
    self.close = close
    self.goalClient = .init()
  }
  
  var physicalActivitiesString: String {
    if physicalActivities.count == PhysicalActivity.allCases.count
        || physicalActivities.isEmpty {
      return "Toutes_PLC"
    }
    
    return physicalActivities
      .map { $0.name }
      .sorted(by: { $0.localizedCaseInsensitiveCompare($1) == .orderedAscending})
      .formatted(.list(type: .and))
  }
  
  var trainingFrequencyValueString: String {
    switch trainingFrequencyPeriod {
    case .daily:
      "\(trainingFrequencyValue) par jour_PLC"
    case .weekly:
      "\(trainingFrequencyValue) par semaine_PLC"
    case .monthly:
      "\(trainingFrequencyValue) par mois_PLC"
    case .session:
      "[error]"
    }
  }
  
  var trainingFrequencyValueRange: ClosedRange<UInt32> {
    switch trainingFrequencyPeriod {
    case .daily:
      Constraints.PhysicalActivityGoal.TrainingFrequency.Value.rangeDaily
    case .weekly:
      Constraints.PhysicalActivityGoal.TrainingFrequency.Value.rangeWeekly
    case .monthly:
      Constraints.PhysicalActivityGoal.TrainingFrequency.Value.rangeMontly
    default:
      Constraints.PhysicalActivityGoal.TrainingFrequency.Value.rangeDaily
    }
  }
  
  var burnedCaloriesValueRange: ClosedRange<UInt32> {
    switch burnedCaloriesPeriod {
    case .daily:
      Constraints.PhysicalActivityGoal.BurnedCalories.Value.rangeDaily
    case .weekly:
      Constraints.PhysicalActivityGoal.BurnedCalories.Value.rangeWeekly
    case .monthly:
      Constraints.PhysicalActivityGoal.BurnedCalories.Value.rangeMontly
    case .session:
      Constraints.PhysicalActivityGoal.BurnedCalories.Value.rangeSession
    }
  }
  
  var burnedCaloriesValueStep: UInt32.Stride {
    if burnedCaloriesValue < 1_000 {
      Constraints.PhysicalActivityGoal.BurnedCalories.Value.stepUnder1_000
    } else if burnedCaloriesValue < 5_000 {
      Constraints.PhysicalActivityGoal.BurnedCalories.Value.stepUnder5_000
    } else if burnedCaloriesValue < 10_000 {
      Constraints.PhysicalActivityGoal.BurnedCalories.Value.stepUnder10_000
    } else if burnedCaloriesValue < 50_000 {
      Constraints.PhysicalActivityGoal.BurnedCalories.Value.stepUnder50_000
    } else if burnedCaloriesValue < 100_000 {
      Constraints.PhysicalActivityGoal.BurnedCalories.Value.stepUnder100_000
    } else {
      Constraints.PhysicalActivityGoal.BurnedCalories.Value.stepMax
    }
  }
  
  var burnedCaloriesValueString: String {
    let measurement = Measurement(value: Double(burnedCaloriesValue),
                                  unit: UnitEnergy.kilocalories)
    
    return measurement.formatted(.measurement(width: .abbreviated,
                                              usage: .workout))
  }
  
  var sessionDurationValueRange: ClosedRange<UInt32> {
    switch sessionDurationPeriod {
    case .daily:
      Constraints.PhysicalActivityGoal.SessionDuration.Value.rangeDaily
    case .weekly:
      Constraints.PhysicalActivityGoal.SessionDuration.Value.rangeWeekly
    case .monthly:
      Constraints.PhysicalActivityGoal.SessionDuration.Value.rangeMontly
    default:
      Constraints.PhysicalActivityGoal.SessionDuration.Value.rangeDaily
    }
  }
  
  var sessionDurationValueStep: UInt32.Stride {
    if sessionDurationValue < 300 {
      Constraints.PhysicalActivityGoal.SessionDuration.Value.stepUnder300
    } else if sessionDurationValue < 600 {
      Constraints.PhysicalActivityGoal.SessionDuration.Value.stepUnder600
    } else if sessionDurationValue < 1_200 {
      Constraints.PhysicalActivityGoal.SessionDuration.Value.stepUnder1_200
    } else if sessionDurationValue < 3_000 {
      Constraints.PhysicalActivityGoal.SessionDuration.Value.stepUnder3_000
    } else if sessionDurationValue < 6_000 {
      Constraints.PhysicalActivityGoal.SessionDuration.Value.stepUnder6_000
    } else {
      Constraints.PhysicalActivityGoal.SessionDuration.Value.stepMax
    }
  }
  
  var sessionDurationValueString: String {
    let duration = Duration.seconds(Double(sessionDurationValue) * 60.0)
    
    return duration.formatted(.units(width: .abbreviated))
  }
  
  func closeForm() {
    close()
  }
  
  func createGoal() {
    warningMessage = nil
    isLoading = true
    
    defer {
      isLoading = false
    }
    
    guard let token = userStore.token else {
      warningMessage = "Tu n'es pas connecté._PLC"
      return
    }
    
    var tempPeriod: PhysicalActivityGoal.Period = .daily
    var tempTargetValue: UInt32 = 1
    
    switch category {
    case .trainingFrequency:
      tempPeriod = trainingFrequencyPeriod
      tempTargetValue = trainingFrequencyValue
    case .burnedCalories:
      tempPeriod = burnedCaloriesPeriod
      tempTargetValue = burnedCaloriesValue
    case .sessionDuration:
      tempPeriod = sessionDurationPeriod
      tempTargetValue = sessionDurationValue
    }
    
    let payload = PhysicalActivityGoalAPI.PhysicalActivityGoalRequest(
      category: category,
      physicalActivities: physicalActivities,
      period: tempPeriod,
      targetValue: tempTargetValue
    )
    
    Task {
      do {
        try await goalClient.create(payload,
                                    token: token)
        
        close()
      } catch {
        warningMessage = error.localizedDescription
      }
    }
  }
}
