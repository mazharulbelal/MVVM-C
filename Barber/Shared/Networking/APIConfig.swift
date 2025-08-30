//
//  APIConfig.swift
//  Barber
//
//  Created by Md Mazharul Islam on 30/8/25.
//

import Foundation

final class APIConfig {
  static let shared = APIConfig()
  private init() {}
  private(set) var environment: AppEnvironment = .production
  
  var baseURL: String { environment.baseURL }
  func setEnvironment(_ env: AppEnvironment) {
    environment = env
    print("[APIConfig] Environment switched to: \(env)")
  }
}


enum AppEnvironment {
  case development
  case staging
  case production
  
  var baseURL: String {
    switch self {
    case .development:
      return "https://dev.api.github.com"
    case .staging:
      return "https://staging.api.github.com"
    case .production:
      return "https://api.github.com"
    }
  }
}
