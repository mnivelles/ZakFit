//
//  DailyCalorieGoalAPIClient.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 04/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

enum DailyCalorieGoalAPI {
  struct Client: Sendable {
    private let baseClient: BaseAPIClient<DailyCalorieGoalAPI.Failure>
    
    init(baseClient: BaseAPIClient<DailyCalorieGoalAPI.Failure> = .init()) {
      self.baseClient = baseClient
    }
    
    func create(_ payload: DailyCalorieGoalAPI.DailyCalorieGoalRequest,
                token: String) async throws {
      _ = try await baseClient.perform(path: "daily-calorie-goals",
                                       method: .post,
                                       body: payload,
                                       authenticationToken: token)
    }
    
    func fetchGoal(token: String) async throws -> DailyCalorieGoalAPI.DailyCalorieGoalResponse {
      try await baseClient.request(path: "daily-calorie-goals",
                                   method: .get,
                                   authenticationToken: token)
    }
    
    func update(_ payload: DailyCalorieGoalAPI.DailyCalorieGoalRequest,
                token: String) async throws {
      _ = try await baseClient.perform(path: "daily-calorie-goals",
                                       method: .put,
                                       body: payload,
                                       authenticationToken: token)
    }
    
    func delete(token: String) async throws {
      _ = try await baseClient.perform(path: "daily-calorie-goals",
                                       method: .delete,
                                       authenticationToken: token)
    }
  }
}
