//
//  APIConfig.swift
//  Barber
//
//  Created by Md Mazharul Islam on 30/8/25.
//
import Foundation

enum AppEnvironment {
  case dev, staging, prod
  var baseURL: String {
    switch self {
    case .dev:
      return "https://dev.api.github.com"
    case .staging:
      return "https://staging.api.github.com"
    case .prod:
      return "https://api.github.com"
    }
  }
}

final class EnvironmentConfig {
  static let shared = EnvironmentConfig()
  private init() {}
  
  var current: AppEnvironment = .prod
  var baseURL: String { current.baseURL }
  
  func set(_ environment: AppEnvironment) {
    current = environment
    print("[EnvironmentConfig] Environment set to \(environment), baseURL: \(baseURL)")
  }
}
