//
//  DailyCaloriesCalculator.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 04/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

enum DailyCaloriesCalculator {
  
  enum CalculationError: Error, LocalizedError {
    case invalidAge
    case invalidMass
    case invalidHeight
    
    var errorDescription: String? {
      switch self {
      case .invalidAge:
        return "L'âge doit être compris entre 1 et 120._PLC"
      case .invalidMass:
        return "La masse doit être supérieure à 0 kg._PLC"
      case .invalidHeight:
        return "La taille doit être supérieure à 0 cm._PLC"
      }
    }
  }

  /// Basal Metabolic Rate in kcal/day (Mifflin-St Jeor)
  static func bmr(
    gender: PersonGender,
    age: Int,
    massKg: Double,
    heightCm: Double
  ) throws -> Double {
    guard (1...120).contains(age) else {
      throw CalculationError.invalidAge
    }
    
    guard massKg > 0 else {
      throw CalculationError.invalidMass
    }
    
    guard heightCm > 0 else {
      throw CalculationError.invalidHeight
    }
    
    let base = 10 * massKg + 6.25 * heightCm - 5 * Double(age)
    
    switch gender {
    case .male:
      return base + 5
    case .female:
      return base - 161
    case .other:
      // Average of the male and female
      return base - 78
    }
  }
  
  /// Total Daily Energy Expenditure in kcal/day (BMR x activity multiplier).
  static func tdee(
    bmr: Double,
    activityLevel: PhysicalActivityLevel
  ) -> Double {
    bmr * activityLevel.multiplier
  }
  
  /// Daily calorie target in kcal/day, computed from the raw user information.
  static func dailyCalories(
    gender: PersonGender,
    age: Int,
    massKg: Double,
    heightCm: Double,
    activityLevel: PhysicalActivityLevel
  ) throws -> Double {
    let bmr = try bmr(
      gender: gender,
      age: age,
      massKg: massKg,
      heightCm: heightCm
    )
    return tdee(bmr: bmr, activityLevel: activityLevel)
  }
}
