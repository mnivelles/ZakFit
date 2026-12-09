//
//  DailyCalorieGoalAPIDTO.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 04/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

extension DailyCalorieGoalAPI {
  struct DailyCalorieGoalRequest: Encodable {
    let category: DailyCalorieGoal.Category
    let physicalActivityLevel: PhysicalActivityLevel
    let customEnergyInKilocalories: UInt16
  }
  
  struct DailyCalorieGoalResponse: Decodable {
    let id: UUID
    let category: DailyCalorieGoal.Category
    let physicalActivityLevel: PhysicalActivityLevel?
    let customEnergyInKilocalories: UInt16?
    let currentValue: UInt16?
  }
}
