//
//  KeychainUtils.swift
//  ZakFit
//  
//  Created by Mathieu Nivelles on 27/11/2026.
//  Copyright © 2026 Mathieu Nivelles. All rights reserved.
//  

import Foundation

enum KeychainUtils {
  static func save(_ value: String, for key: String, in account: String) throws {
    guard let data = value.data(using: .utf8) else {
      throw KeychainUtilsError.parsing
    }
    
    let query: [String: Any] = [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrService as String: key,
      kSecAttrAccount as String: account
    ]
    
    let attributes: [String: Any] = [
      kSecValueData as String: data,
      kSecAttrAccessible as String: kSecAttrAccessibleAfterFirstUnlock
    ]
    
    // 1. Tente de mettre à jour l'item existant
    var status = SecItemUpdate(query as CFDictionary, attributes as CFDictionary)
    
    // 2. S'il n'existe pas, on le crée
    if status == errSecItemNotFound {
      var newItem = query
      newItem.merge(attributes) { $1 }
      status = SecItemAdd(newItem as CFDictionary, nil)
    }
    
    guard status == errSecSuccess else {
      throw KeychainUtilsError.unexpectedStatus
    }
  }
  
  static func read(for key: String, in account: String) throws -> String {
    let query: [String: AnyObject] = [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrService as String: key as AnyObject,
      kSecAttrAccount as String: account as AnyObject,
      kSecMatchLimit as String: kSecMatchLimitOne,
      kSecReturnAttributes as String: kCFBooleanTrue,
      kSecReturnData as String: kCFBooleanTrue,
    ]
    
    // Try to fetch the existing keychain item that matches the query.
    var queryResult: AnyObject?
    let status = withUnsafeMutablePointer(to: &queryResult) {
      SecItemCopyMatching(query as CFDictionary, UnsafeMutablePointer($0))
    }
    
    // Check the return status and throw an error if appropriate.
    guard status != errSecItemNotFound else {
      throw KeychainUtilsError.unexpectedStatus
    }
    
    guard status == noErr else {
      throw KeychainUtilsError.unexpectedStatus
    }
    
    // Parse the password string from the query result.
    guard let existingItem = queryResult as? [String: AnyObject],
          let passwordData = existingItem[kSecValueData as String] as? Data,
          let password = String(data: passwordData, encoding: String.Encoding.utf8)
            else {
      throw KeychainUtilsError.parsing
    }
    
    return password
  }
  
  static func delete(for key: String, in account: String) throws {
    let query: [String: AnyObject] = [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrService as String: key as AnyObject,
      kSecAttrAccount as String: account as AnyObject,
    ]
    
    let status = SecItemDelete(query as CFDictionary)
    
    guard status == errSecSuccess || status == errSecItemNotFound else {
      throw KeychainUtilsError.unexpectedStatus
    }
  }
}

enum KeychainUtilsError: Error {
  case unexpectedStatus
  case parsing
}
