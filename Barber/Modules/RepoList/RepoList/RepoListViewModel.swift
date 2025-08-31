//
//  RepoListViewModel.swift
//  SwiftUI-MVVM-C
//
//  Created by Nguyen Cong Huy on 5/17/21.
//

import Foundation
import Combine

class RepoListViewModel: ObservableObject {
    @Published var repos: [Repo] = []
    var networkClient: AppNetworkProvider = AppNetworkClient()
    
    func getRepos() {
        networkClient
            .getRepos(username: "huynguyencong")
            .replaceError(with: [])
            .assign(to: &$repos)
    }
}
