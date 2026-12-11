//
//  DailyCalorieGoalAPIDTO.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 04/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

extension PhysicalActivityGoalAPI {
  struct PhysicalActivityGoalRequest: Encodable {
    let category: PhysicalActivityGoal.Category
    let physicalActivities: Set<PhysicalActivity>
    let period: PhysicalActivityGoal.Period
    let targetValue: UInt32
  }
  
  struct PhysicalActivityGoalResponse: Decodable, Identifiable {
    let id: UUID
    let category: PhysicalActivityGoal.Category
    let physicalActivities: Set<PhysicalActivity>
    let period: PhysicalActivityGoal.Period
    let targetValue: UInt32
    let currentValue: UInt32
    let progress: Double
  }
}
