

import SwiftUI

struct AuthCoordinator: View {
  @Environment(\.presentationMode) var presentationMode
  @Environment(\.openURL) var openURL
  
  let username: String
  
  var body: some View {
    NavigationView {
      ProfileView(username: username)
        .navigationBarItems(leading: Button("Close", action: {
          presentationMode.wrappedValue.dismiss()
        }))
    }
  }
}
