//
//  AuthAPIClient.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 23/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

enum AuthAPI {
  struct Client: Sendable {
    private let baseClient: BaseAPIClient<AuthAPI.Failure>
    
    init(baseClient: BaseAPIClient<AuthAPI.Failure> = .init()) {
      self.baseClient = baseClient
    }
    
    func register(_ payload: AuthAPI.RegisterRequest) async throws -> AuthAPI.AuthResponse {
      try await baseClient.request(path: "auth/register",
                                   method: .post,
                                   body: payload)
    }
    
    func logIn(_ payload: AuthAPI.LogInRequest) async throws -> AuthAPI.AuthResponse {
      return try await baseClient.request(path: "auth/login",
                                          method: .post,
                                          body: payload)
    }
  }
}
