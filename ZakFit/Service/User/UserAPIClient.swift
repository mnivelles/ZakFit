//
//  UserAPIClient.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 27/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

enum UserAPI {
  struct Client: Sendable {
    private let baseClient: BaseAPIClient<UserAPI.Failure>
    
    init(baseClient: BaseAPIClient<UserAPI.Failure> = .init()) {
      self.baseClient = baseClient
    }
    
    func fetchOne(token: String) async throws -> UserAPI.UserResponse {
      try await baseClient.request(path: "users/me",
                                   method: .get,
                                   authenticationToken: token)
    }
  }
}
