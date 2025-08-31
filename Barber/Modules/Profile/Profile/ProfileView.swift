

import SwiftUI

struct ProfileView: View {
  @StateObject private var viewModel = AuthViewModel()
  
  var body: some View {
    VStack {
      switch viewModel.state {
      case .idle:
        Text("Enter username").foregroundColor(.gray)
      case .loading:
        ProgressView("Loading...")
      case .success(let user):
        VStack(spacing: 8) {
          Text(user.name ?? "dd")
            .font(.title)
          Text("Following: \(user.following ?? 0)")
            .foregroundColor(.secondary)
        }
      case .failure(let message):
        Text("Error: \(message)").foregroundColor(.red)
      }
    }
    .padding()
    .onAppear {
      viewModel.getUser(username: "octocat")
    }
  }
}
