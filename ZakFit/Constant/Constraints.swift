//
//  Constraints.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 20/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

enum Constraints {
  enum User {
    enum Email {}
    
    enum FirstName {
      static let length = 1...50
    }
    
    enum LastName {
      static let length = 1...50
    }
    
    enum Password {
      static let length = 8...100
    }
    
    enum BirthYear {
      static let min: UInt16 = 1900
      static let max: UInt16 = 2020
      static let range = min...max
    }
    
    enum MassInKilograms {
      static let min: UInt8 = 40
      static let max: UInt8 = 240
      static let range = min...max
    }
    
    enum HeightInCentimeters {
      static let min: UInt8 = 75
      static let max: UInt8 = 250
      static let range = min...max
    }
  }
  
  enum Workout {
    enum DateTime {
      static let min: Date = Date.from(year: 2001, month: 1, day: 1)
      static let max: Date = .now.addingTimeInterval(3600 * 24 * 30)
      static let range = min...max
    }
    
    enum DurationInMinutes {
      static let min: UInt16 = 1
      static let max: UInt16 = 1440 // 24 h
      static let range = min...max
    }
    
    enum EnergyBurnedInKilocalories {
      static let min: UInt16 = 0
      static let max: UInt16 = 8_000
      static let range = min...max
      static let step: UInt16.Stride = 10
    }
  }
  
  enum Meal {
    enum DateTime {
      static let min: Date = Date.from(year: 2001, month: 1, day: 1)
      static let max: Date = .now.addingTimeInterval(3600 * 24 * 30)
      static let range = min...max
    }
    
    enum Food {
      enum Name {
        static let length = 1...70
      }
      
      enum QuantityInGrams {
        static let min: UInt16 = 10
        static let max: UInt16 = 2_000
        static let range = min...max
        static let step: UInt16.Stride = 5
      }
      
      enum QuantityInUnit {
        static let min: UInt16 = 1
        static let max: UInt16 = 200
        static let range = min...max
        static let step: UInt16.Stride = 1
      }
      
      enum EnergyInKilocalories {
        static let min: UInt16 = 0
        static let max: UInt16 = 8_000
        static let range = min...max
        static let step: UInt16.Stride = 10
      }
    }
  }
  
  enum CalorieGoal {
    enum EnergyInKilocalories {
      static let min: UInt16 = 100
      static let max: UInt16 = 8_000
      static let range = min...max
      static let step: UInt16.Stride = 10
    }
  }
  
  enum PhysicalActivityGoal {
    enum TrainingFrequency {
      enum Value {
        static let base: UInt32 = 1
        static let min: UInt32 = 1
        static let maxDaily: UInt32 = 24
        static let maxWeekly: UInt32 = 56
        static let maxMonthly: UInt32 = 128
        static let rangeDaily = min...maxDaily
        static let rangeWeekly = min...maxWeekly
        static let rangeMontly = min...maxMonthly
        static let step: UInt32.Stride = 1
      }
    }
    
    enum BurnedCalories {
      enum Value {
        static let base: UInt32 = 100
        static let min: UInt32 = 10
        static let maxSession: UInt32 = 8_000
        static let maxDaily: UInt32 = 16_000
        static let maxWeekly: UInt32 = 72_000
        static let maxMonthly: UInt32 = 320_000
        static let rangeSession = min...maxSession
        static let rangeDaily = min...maxDaily
        static let rangeWeekly = min...maxWeekly
        static let rangeMontly = min...maxMonthly
        static let stepUnder1_000: UInt32.Stride = 10
        static let stepUnder5_000: UInt32.Stride = 100
        static let stepUnder10_000: UInt32.Stride = 200
        static let stepUnder50_000: UInt32.Stride = 500
        static let stepUnder100_000: UInt32.Stride = 1_000
        static let stepMax: UInt32.Stride = 2_000
      }
    }
    
    enum SessionDuration {
      enum Value {
        static let base: UInt32 = 5
        static let min: UInt32 = 1
        static let maxDaily: UInt32 = 1_440
        static let maxWeekly: UInt32 = 7_200
        static let maxMonthly: UInt32 = 36_000
        static let rangeDaily = min...maxDaily
        static let rangeWeekly = min...maxWeekly
        static let rangeMontly = min...maxMonthly
        static let stepUnder300: UInt32.Stride = 1
        static let stepUnder600: UInt32.Stride = 5
        static let stepUnder1_200: UInt32.Stride = 10
        static let stepUnder3_000: UInt32.Stride = 20
        static let stepUnder6_000: UInt32.Stride = 30
        static let stepMax: UInt32.Stride = 60
      }
    }
  }
  
  enum MacronutrientGoal {
    enum MassInGrams {
      static let base: UInt16 = 10
      static let min: UInt16 = 1
      static let max: UInt16 = 5_000
      static let range = min...max
      static let stepUnder500: UInt16.Stride = 1
      static let stepUnder1_000: UInt16.Stride = 5
      static let stepMax: UInt32.Stride = 10
    }
  }
  
  static func isEmail(_ email: String) -> Bool {
    let regex = #/^[A-Za-z0-9._%+\-]+@[A-Za-z0-9\-]+(\.[A-Za-z0-9\-]+)*\.[A-Za-z]{2,}$/#
    
    let trimmedEmail = email.trimmed
    
    // RFC 5321
    guard email.trimmed.count <= 254 else {
      return false
    }
    
    guard trimmedEmail.wholeMatch(of: regex) != nil else {
      return false
    }
    
    return true
  }
  
  static func hasUppercaseLetter(_ text: String) -> Bool {
    text.contains { $0.isUppercase }
  }
  
  static func hasLowercaseLetter(_ text: String) -> Bool {
    text.contains { $0.isLowercase }
  }
  
  static func hasAtLeastOneNumber(_ text: String) -> Bool {
    text.contains { $0.isNumber }
  }
  
  static func hasAtLeastXcharacters(_ text: String, minLength: Int) -> Bool {
    text.count >= minLength
  }
  
  static func hasAtMostXcharacters(_ text: String, maxLength: Int) -> Bool {
    text.count <= maxLength
  }
}
