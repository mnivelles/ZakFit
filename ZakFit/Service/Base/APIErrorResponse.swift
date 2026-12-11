//
//  APIErrorResponse.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 23/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

struct APIErrorResponse: Decodable {
  let error: Bool
  let reason: String
}
