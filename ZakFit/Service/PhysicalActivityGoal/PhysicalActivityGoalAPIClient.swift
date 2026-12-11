//
//  DailyCalorieGoalAPIClient.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 04/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

enum PhysicalActivityGoalAPI {
  struct Client: Sendable {
    private let baseClient: BaseAPIClient<PhysicalActivityGoalAPI.Failure>
    
    init(baseClient: BaseAPIClient<PhysicalActivityGoalAPI.Failure> = .init()) {
      self.baseClient = baseClient
    }
    
    func create(_ payload: PhysicalActivityGoalAPI.PhysicalActivityGoalRequest,
                token: String) async throws {
      _ = try await baseClient.perform(path: "physical-activity-goals",
                                       method: .post,
                                       body: payload,
                                       authenticationToken: token)
    }
    
    func fetchAll(token: String) async throws -> [PhysicalActivityGoalAPI.PhysicalActivityGoalResponse] {
      try await baseClient.request(path: "physical-activity-goals",
                                   method: .get,
                                   authenticationToken: token)
    }
    
    func delete(id: UUID,
                token: String) async throws {
      _ = try await baseClient.perform(path: "physical-activity-goals/\(id.uuidString)",
                                       method: .delete,
                                       authenticationToken: token)
    }
  }
}
