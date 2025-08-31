
import Foundation
import Combine

protocol AppNetworkProvider {
  func getRepos(username: String) -> AnyPublisher<[Repo], Error>
  func getRepo(username: String, name: String) -> AnyPublisher<Repo, Error>
  func getUser(username: String) -> AnyPublisher<User, Error>
}

final class AppNetworkClient: AppNetworkProvider {
  
  private let networkClient: NetworkProvider = URLSessionNetworkClient.shared
  
  func getRepos(username: String) -> AnyPublisher<[Repo], Error> {
    networkClient.request(Router.repos(username: username)).decode()
  }
  
  func getRepo(username: String, name: String) -> AnyPublisher<Repo, Error> {
    networkClient.request(Router.repo(username: username, name: name)).decode()
  }
  
  func getUser(username: String) -> AnyPublisher<User, Error> {
    networkClient.request(Router.user(username: username)).decode()
  }
}
