

import Foundation
import Combine
import Alamofire

final class URLSessionNetworkClient: NetworkProvider {
  static let shared = URLSessionNetworkClient()
  private let session: URLSession = .shared
  
  private init() {}
  
  func request(_ info: RequestInfoConvertible) -> AnyPublisher<Data, Error> {
    let requestInfo = info.asRequestInfo()
    var urlRequest: URLRequest
    do {
      urlRequest = try URLRequest(url: requestInfo.url, method: requestInfo.method, headers: requestInfo.headers)
      if let params = requestInfo.parameters {
        urlRequest.httpBody = try JSONSerialization.data(withJSONObject: params)
      }
    } catch {
      return Fail(error: error).eraseToAnyPublisher()
    }
    
    return session.dataTaskPublisher(for: urlRequest)
      .map(\.data)
      .mapError { $0 as Error }
      .eraseToAnyPublisher()
  }
}

extension URLRequest {
  init(url: String, method: HTTPMethod, headers: HTTPHeaders?) throws {
    guard let url = URL(string: url) else { throw URLError(.badURL) }
    self.init(url: url)
    self.httpMethod = method.rawValue
    headers?.forEach { self.setValue($0.value, forHTTPHeaderField: $0.name) }
  }
}

