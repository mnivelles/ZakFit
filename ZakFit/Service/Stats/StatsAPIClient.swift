//
//  MealAPIClient.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 02/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

enum StatsAPI {
  struct Client: Sendable {
    private let baseClient: BaseAPIClient<StatsAPI.Failure>
    
    init(baseClient: BaseAPIClient<StatsAPI.Failure> = .init()) {
      self.baseClient = baseClient
    }
    
    func fetchWeeklyStats(token: String) async throws -> [StatsAPI.WeeklyStatsResponse] {
      try await baseClient.request(path: "stats/weekly",
                                   method: .get,
                                   authenticationToken: token)
    }
    
    func fetchMonthlyStats(token: String) async throws -> [StatsAPI.MonthlyStatsResponse] {
      try await baseClient.request(path: "stats/monthly",
                                   method: .get,
                                   authenticationToken: token)
    }
  }
}
