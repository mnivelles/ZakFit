//
//  DailyMacronutrientGoalAPIClient.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 04/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

enum DailyMacronutrientGoalAPI {
  struct Client: Sendable {
    private let baseClient: BaseAPIClient<DailyMacronutrientGoalAPI.Failure>
    
    init(baseClient: BaseAPIClient<DailyMacronutrientGoalAPI.Failure> = .init()) {
      self.baseClient = baseClient
    }
    
    func save(_ payload: DailyMacronutrientGoalAPI.DailyMacronutrientGoalRequest,
              token: String) async throws {
      _ = try await baseClient.perform(path: "daily-macronutrient-goals",
                                       method: .post,
                                       body: payload,
                                       authenticationToken: token)
    }
    
    func fetchAll(token: String) async throws -> [DailyMacronutrientGoalAPI.DailyMacronutrientGoalResponse] {
      try await baseClient.request(path: "daily-macronutrient-goals",
                                   method: .get,
                                   authenticationToken: token)
    }
    
    func delete(category: DailyMacronutrientGoal.Category,
                token: String) async throws {
      _ = try await baseClient.perform(path: "daily-macronutrient-goals/\(category.rawValue)",
                                       method: .delete,
                                       authenticationToken: token)
    }
  }
}
