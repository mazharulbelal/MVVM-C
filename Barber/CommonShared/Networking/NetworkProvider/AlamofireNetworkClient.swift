
import Alamofire
import Combine
import SwiftUI

final class AlamofireNetworkClient: NetworkProvider {
  static let shared = AlamofireNetworkClient()
  private let session: Session = .default
  private init() {}
  
  func request(_ info: RequestInfoConvertible) -> AnyPublisher<Data, Error> {
    let requestInfo = info.asRequestInfo()
    return session.request(
      requestInfo.url,
      method: requestInfo.method,
      parameters: requestInfo.parameters,
      encoding: requestInfo.encoding,
      headers: requestInfo.headers
    )
    .publishData()
    .tryMap { response in
      switch response.result {
      case .success(let data): return data
      case .failure(let error): throw error
      }
    }
    .eraseToAnyPublisher()
  }
}
