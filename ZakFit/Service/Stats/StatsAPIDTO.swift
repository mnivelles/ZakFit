//
//  MealAPIDTO.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 02/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

extension StatsAPI {
  struct WeeklyStatsResponse: Decodable {
    let startDate: Date
    let endDate: Date
    let caloriesBurned: UInt
    let workoutsCount: UInt
    let mealsCount: UInt
    let caloriesConsumed: UInt
    let dailyCaloriesBurned: [UInt]
  }
  
  struct MonthlyStatsResponse: Decodable {
    let startDate: Date
    let caloriesBurned: UInt
    let workoutsCount: UInt
    let mealsCount: UInt
    let caloriesConsumed: UInt
    let dailyCaloriesBurned: [UInt]
  }
}
