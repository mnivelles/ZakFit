//
//  MealAPIClient.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 02/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

enum MealAPI {
  struct Client: Sendable {
    private let baseClient: BaseAPIClient<MealAPI.Failure>
    
    init(baseClient: BaseAPIClient<MealAPI.Failure> = .init()) {
      self.baseClient = baseClient
    }
    
    func create(_ payload: MealAPI.MealRequest,
                token: String) async throws {
      _ = try await baseClient.perform(path: "meals",
                                       method: .post,
                                       body: payload,
                                       authenticationToken: token)
    }
    
    func fetchDayMealSummaries(token: String) async throws -> [MealAPI.DayMealSummaryResponse] {
      try await baseClient.request(path: "meals/days",
                                   method: .get,
                                   authenticationToken: token)
    }
    
    func fetchDayMealSummary(date: Date,
                             token: String) async throws -> MealAPI.DayMealSummaryResponse {
      let dateString = convertToDateString(date: date)
      
      return try await baseClient.request(path: "meals/days/\(dateString)",
                                          method: .get,
                                          authenticationToken: token)
    }
    
    func fetchMealSummaries(date: Date,
                            token: String) async throws -> [MealAPI.MealSummaryResponse] {
      let dateString = convertToDateString(date: date)
      
      return try await baseClient.request(path: "meals/days/\(dateString)/meals",
                                          method: .get,
                                          authenticationToken: token)
    }
    
    func fetchMealSummary(id: UUID,
                          token: String) async throws -> MealAPI.MealSummaryResponse {
      try await baseClient.request(path: "meals/\(id.uuidString)",
                                   method: .get,
                                   authenticationToken: token)
    }
    
    func fetchMealFoodItems(id: UUID,
                            token: String) async throws -> MealAPI.MealFoodItemsResponse {
      try await baseClient.request(path: "meals/\(id.uuidString)/items",
                                   method: .get,
                                   authenticationToken: token)
    }
    
    private func convertToDateString(date: Date,
                                     timeZone: TimeZone = .current) -> String {
      let formatter = DateFormatter()
      formatter.dateFormat = "yyyy-MM-dd"
      formatter.timeZone = timeZone
      formatter.locale = Locale(identifier: "en_US_POSIX")
      return formatter.string(from: date)
    }
  }
}
