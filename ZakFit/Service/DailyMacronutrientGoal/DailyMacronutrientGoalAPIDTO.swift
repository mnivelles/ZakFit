//
//  DailyMacronutrientGoalAPIDTO.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 04/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

extension DailyMacronutrientGoalAPI {
  struct DailyMacronutrientGoalRequest: Encodable {
    let category: DailyMacronutrientGoal.Category
    let massInGrams: UInt16
  }
  
  struct DailyMacronutrientGoalResponse: Decodable, Identifiable {
    let id: UUID
    let category: DailyMacronutrientGoal.Category
    let targetMassInGrams: UInt16
    let currentMassInGrams: UInt16
  }
}
