//
//  RepoDetailsViewModel.swift
//  SwiftUI-MVVM-C
//
//  Created by Nguyen Cong Huy on 5/18/21.
//

import Foundation
import Combine

class RepoDetailsViewModel: ObservableObject {
  
  @Published var repo: Repo?
  @Published var repoName: String?
  var networkClient: GithubNetworkProvider = GithubNetworkClient()
  var s = Set<AnyCancellable>()
  
  init() {
    bind()
  }
  
  private func bind() {
    $repo.map({ $0?.name }).assign(to: &$repoName)
    
  }
  
  func getRepo(username: String, name: String) {
    networkClient.getRepo(username: username, name: name)
      .map({ Optional.some($0) })
      .replaceError(with: nil)
      .assign(to: &$repo)
  }
  
}
