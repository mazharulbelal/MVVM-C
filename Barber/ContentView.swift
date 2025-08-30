//
//  ContentView.swift
//  Barber
//
//  Created by Md Mazharul Islam on 30/8/25.
//

import SwiftUI

struct ContentView: View {
    static let username = "mazharulbelal"
    
    var body: some View {
        NavigationView {
            RepoListCoordinator(username: Self.username)
        }
    }
}


#Preview {
    ContentView()
}
