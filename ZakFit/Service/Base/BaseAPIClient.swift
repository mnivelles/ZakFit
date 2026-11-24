//
//  BaseAPIClient.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 23/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//

import Foundation

struct BaseAPIClient<ErrorType: DomainAPIError>: Sendable {
  private let baseURL: URL
  private let session: URLSession
  private let decoder: JSONDecoder
  private let encoder: JSONEncoder
  
  init(
    baseURL: URL = URL(string: "http://localhost:8080/api/v0")!,
    session: URLSession? = nil,
    decoder: JSONDecoder? = nil,
    encoder: JSONEncoder? = nil
  ) {
    self.baseURL = baseURL
    
    if let session {
      self.session = session
    } else {
      let configuration = URLSessionConfiguration.default
      configuration.timeoutIntervalForRequest = 20   // Échoue après 20s sans réponse
      configuration.timeoutIntervalForResource = 30  // Échoue après 30s au total
      configuration.waitsForConnectivity = false     // Échoue immédiatement si le réseau est coupé
      self.session = URLSession(configuration: configuration)
    }
    
    if let decoder {
      self.decoder = decoder
    } else {
      let defaultDecoder = JSONDecoder()
      defaultDecoder.dateDecodingStrategy = .iso8601
      self.decoder = defaultDecoder
    }
    
    if let encoder {
      self.encoder = encoder
    } else {
      let defaultEncoder = JSONEncoder()
      defaultEncoder.dateEncodingStrategy = .iso8601
      self.encoder = defaultEncoder
    }
  }
  
  func perform(
    path: String,
    queryItems: [URLQueryItem] = [],
    method: HTTPMethod,
    bodyData: Data? = nil,
    authenticationToken token: String? = nil
  ) async throws -> Data {
    var url = baseURL.appendingPathComponent(path)
    
    if !queryItems.isEmpty {
      var components = URLComponents(url: url, resolvingAgainstBaseURL: false)
      components?.queryItems = queryItems
      if let urlWithQuery = components?.url {
        url = urlWithQuery
      }
    }
    
    var urlRequest = URLRequest(url: url)
    urlRequest.httpMethod = method.rawValue
    urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
    
    if let bodyData {
      urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
      urlRequest.httpBody = bodyData
    }
    
    if let token {
      urlRequest.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
    }
    
    let (data, response) = try await session.data(for: urlRequest)
    
    guard let http = response as? HTTPURLResponse else {
      throw ErrorType.invalidResponse
    }
    
    guard (200 ..< 300).contains(http.statusCode) else {
      let reason = (try? decoder.decode(APIErrorResponse.self, from: data))?.reason
      ?? HTTPURLResponse.localizedString(forStatusCode: http.statusCode)
      throw ErrorType.badStatus(http.statusCode, reason)
    }
    
    return data
  }
  
  @discardableResult
  func perform<Body: Encodable>(
    path: String,
    queryItems: [URLQueryItem] = [],
    method: HTTPMethod,
    body: Body,
    authenticationToken: String? = nil
  ) async throws -> Data {
    let encodedBody: Data
    do {
      encodedBody = try encoder.encode(body)
    } catch {
      throw ErrorType.encoding(error)
    }
    
    return try await perform(
      path: path,
      queryItems: queryItems,
      method: method,
      bodyData: encodedBody,
      authenticationToken: authenticationToken
    )
  }
  
  func request<T: Decodable>(
    path: String,
    queryItems: [URLQueryItem] = [],
    method: HTTPMethod,
    bodyData: Data? = nil,
    authenticationToken: String? = nil
  ) async throws -> T {
    let data = try await perform(
      path: path,
      queryItems: queryItems,
      method: method,
      bodyData: bodyData,
      authenticationToken: authenticationToken
    )
    
    do {
      return try decoder.decode(T.self, from: data)
    } catch {
      throw ErrorType.decoding(error)
    }
  }
  
  func request<T: Decodable, Body: Encodable>(
    path: String,
    queryItems: [URLQueryItem] = [],
    method: HTTPMethod,
    body: Body,
    authenticationToken: String? = nil
  ) async throws -> T {
    let encodedBody: Data
    do {
      encodedBody = try encoder.encode(body)
    } catch {
      throw ErrorType.encoding(error)
    }
    
    return try await request(
      path: path,
      queryItems: queryItems,
      method: method,
      bodyData: encodedBody,
      authenticationToken: authenticationToken
    )
  }
}

extension BaseAPIClient {
  enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case patch = "PATCH"
    case delete = "DELETE"
  }
}
