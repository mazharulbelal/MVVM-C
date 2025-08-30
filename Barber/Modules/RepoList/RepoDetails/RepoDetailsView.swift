//
//  RepoDetailsView.swift
//  SwiftUI-MVVM-C
//
//  Created by Nguyen Cong Huy on 5/18/21.
//

import SwiftUI

struct RepoDetailsView: View {
  @StateObject var viewModel = RepoDetailsViewModel()
  let inputRepo: Repo
  
  
  var body: some View {
    ScrollView(.vertical) {
      VStack(spacing: 16) {
        VStack {
          Text(viewModel.repoName ?? "")
            .font(.title)
            .leadingAlignment()
          
          
        }
      }
      .padding()
    }
    .onLoad {
      viewModel.repo = inputRepo
      
      if let username = inputRepo.owner?.login, let name = inputRepo.name {
        viewModel.getRepo(username: username, name: name)
      }
    }
  }
  
  
}
