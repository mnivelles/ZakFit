//
//  CiqualFoodAPIClient.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 01/12/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//

import Foundation

enum CiqualFoodAPI {
  struct Client: Sendable {
    private let baseClient: BaseAPIClient<CiqualFoodAPI.Failure>
    
    init(baseClient: BaseAPIClient<CiqualFoodAPI.Failure> = .init()) {
      self.baseClient = baseClient
    }
    
    func fetchAll(searchText: String,
                  category: String?,
                  token: String) async throws -> [CiqualFoodAPI.FoodResponse] {
      var params: [URLQueryItem] = []
      
      params.append(.init(name: "q",
                          value: searchText.trimmed))
      
      if let category,
         category.trimmed.isNotEmpty {
        params.append(.init(name: "category",
                            value: category))
      }
      
      return try await baseClient.request(path: "ciqual-foods",
                                          queryItems: params,
                                          method: .get,
                                          authenticationToken: token)
    }
    
    func fetchCategories(token: String) async throws -> [String] {
      try await baseClient.request(path: "ciqual-foods/categories",
                                   method: .get,
                                   authenticationToken: token)
    }
  }
}
