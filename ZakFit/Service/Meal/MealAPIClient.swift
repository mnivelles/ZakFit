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
  }
}
