

import Combine
import Foundation

enum ViewState<Value> {
  case idle
  case loading
  case success(Value)
  case failure(String)
}

extension Publisher where Failure == Error {
  func handleState<Value>(
    _ keyPath: ReferenceWritableKeyPath<Value, ViewState<Output>>,
    on object: Value
  ) -> AnyCancellable where Value: AnyObject {
    
    object[keyPath: keyPath] = .loading
    
    return self
      .receive(on: DispatchQueue.main)
      .sink { completion in
        if case let .failure(error) = completion {
          object[keyPath: keyPath] = .failure(error.localizedDescription)
        }
      } receiveValue: { value in
        object[keyPath: keyPath] = .success(value)
      }
  }
}
