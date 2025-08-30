

import Foundation
import Combine

class AuthViewModel: ObservableObject {
  @Published var user: User?
  @Published var displayName: String?
  @Published var followingText: String?
  var networkClient: GithubNetworkProvider = GithubNetworkClient()
  
  init() {
    bind()
  }
  
  private func bind() {
    
    $user.map({ $0?.name }).assign(to: &$displayName)
    $user.map({ "Following: \($0?.following ?? 0)" }).assign(to: &$followingText)
  }
  
  func getUser(username: String) {
    networkClient.getUser(username: username)
      .optionalize()
      .replaceError(with: nil)
      .assign(to: &$user)
  }
}
