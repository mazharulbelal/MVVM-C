

import Combine

class AuthViewModel: ObservableObject {
  @Published var state: ViewState<User> = .idle
  
  private let networkClient = AppNetworkClient()
  private var cancellables = Set<AnyCancellable>()
  
  func getUser(username: String) {
    networkClient.getUser(username: username)
      .handleState(\.state, on: self)
      .store(in: &cancellables)
  }
}





