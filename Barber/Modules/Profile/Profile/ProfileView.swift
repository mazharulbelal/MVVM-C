

import SwiftUI

struct ProfileView: View {
  @StateObject private var viewModel = AuthViewModel()
  
  let username: String
  
  var user: User? {
    viewModel.user
  }
  
  var body: some View {
    VStack(spacing: 10) {
      
      
      Text(viewModel.displayName ?? "")
        .font(.title2)
        .leadingAlignment()
      
      VStack {
        Text(viewModel.followingText ?? "")
      }
      
    }
    .onAppear(perform: {
      viewModel.getUser(username: username)
    })
    .navigationBarTitle("Profile", displayMode: .inline)
  }
}
