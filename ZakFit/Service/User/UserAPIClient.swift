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
    
    func updateEmail(_ payload: UserAPI.UpdateUserEmailRequest,
                     token: String) async throws {
      _ = try await baseClient.perform(path: "users/update-email",
                                       method: .patch,
                                       body: payload,
                                       authenticationToken: token)
    }
    
    func updatePassword(_ payload: UserAPI.UpdateUserPasswordRequest,
                        token: String) async throws -> AuthAPI.AuthResponse {
      try await baseClient.request(path: "users/update-password",
                                       method: .patch,
                                       body: payload,
                                       authenticationToken: token)
    }
    
    func updateProfile(_ payload: UserAPI.UpdateUserProfileRequest,
                       token: String) async throws {
      _ = try await baseClient.perform(path: "users/me",
                                       method: .patch,
                                       body: payload,
                                       authenticationToken: token)
    }
  }
}
