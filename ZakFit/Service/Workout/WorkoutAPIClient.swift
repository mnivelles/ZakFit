//
//  WorkoutAPIClient.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 26/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

enum WorkoutAPI {
  struct Client: Sendable {
    private let baseClient: BaseAPIClient<WorkoutAPI.Failure>
    
    init(baseClient: BaseAPIClient<WorkoutAPI.Failure> = .init()) {
      self.baseClient = baseClient
    }
    
    func create(_ payload: WorkoutAPI.WorkoutRequest,
                token: String) async throws {
      _ = try await baseClient.perform(path: "workouts",
                                       method: .post,
                                       body: payload,
                                       authenticationToken: token)
    }
    
    func fetchAll(filter: WorkoutListScene.Filter?,
                  token: String) async throws -> [WorkoutAPI.WorkoutResponse] {
      let dateFormatter = ISO8601DateFormatter()
      var queryItems: [URLQueryItem] = []
      
      if let sort = filter?.sort {
        queryItems.append(URLQueryItem(name: "sort",
                                       value: sort.rawValue))
      }
      
      if let physicalActivity = filter?.physicalActivity {
        queryItems.append(URLQueryItem(name: "physicalActivity",
                                       value: physicalActivity.rawValue))
      }
      
      if let minimumDurationInMinutes = filter?.minimumDurationInMinutes {
        queryItems.append(URLQueryItem(name: "minimumDurationInMinutes",
                                       value: "\(minimumDurationInMinutes)"))
      }
      
      if let fromDateTime = filter?.fromDateTime {
        queryItems.append(URLQueryItem(name: "fromDateTime",
                                       value: "\(dateFormatter.string(from: fromDateTime))"))
      }
      
      if let toDateTime = filter?.toDateTime {
        queryItems.append(URLQueryItem(name: "toDateTime",
                                       value: "\(dateFormatter.string(from: toDateTime))"))
      }
      
      return try await baseClient.request(path: "workouts",
                                          queryItems: queryItems,
                                          method: .get,
                                          authenticationToken: token)
    }
  }
}
