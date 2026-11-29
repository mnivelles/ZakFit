//
//  UserStore.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 27/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import SwiftUI

@Observable
final class UserStore {
  private let tokenKey = "user_token"
  private let account = "account"
  
  var token: String? {
    didSet {
      if let token {
        try? KeychainUtils.save(token,
                                for: tokenKey,
                                in: account)
      } else {
        try? KeychainUtils.delete(for: tokenKey,
                                  in: account)
      }
    }
  }
  
  init(token: String? = nil) {
    if let token {
      self.token = token
    } else {
      self.token = try? KeychainUtils.read(for: tokenKey,
                                           in: account)
    }
  }
  
  var hasToken: Bool {
    token != nil
  }

  func addToken(_ newToken: String) {
    token = newToken
  }
  
  func removeToken() {
    token = nil
  }
}
