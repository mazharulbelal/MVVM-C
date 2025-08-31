//
//  RepoListCoordinator.swift
//  SwiftUI-MVVM-C
//
//  Created by Nguyen Cong Huy on 5/17/21.
//


import SwiftUI

struct RepoListCoordinator: View {
    @State private var selectedRepo: Repo?
    @State private var isProfilePresented = false

    let username: String
    @Environment(\.openURL) private var openURL

    var body: some View {
        NavigationStack {
            RepoListView { repo in
                selectedRepo = repo
            }
            .listStyle(PlainListStyle())
            .navigationTitle("\(username)'s repos")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        isProfilePresented = true
                    } label: {
                        Image(systemName: "person.crop.circle")
                    }
                }
            }
            .background(
                // Hidden NavigationLink triggers push animation
                NavigationLink(
                    destination: selectedRepo.map { RepoDetailsView(inputRepo: $0) },
                    isActive: Binding(
                        get: { selectedRepo != nil },
                        set: { if !$0 { selectedRepo = nil } }
                    ),
                    label: { EmptyView() }
                )
                .hidden()
            )
        }
        .fullScreenCover(isPresented: $isProfilePresented) {
            AuthCoordinator(username: username)
        }
    }
}



//import SwiftUI
//
//struct RepoListCoordinator: View {
//  @State private var selectedRepo: Repo?
//  @State private var isProfilePresented = false
//  
//  @Environment(\.openURL) var openURL
//  
//  let username: String
//  
//  var body: some View {
//    VStack {
//      RepoListView(tapOnRepoAction: { repo in
//        selectedRepo = repo
//      })
//      .listStyle(PlainListStyle())
//      .navigationBarTitle("\(username)'s repos", displayMode: .inline)
//      .navigationBarItems(trailing: Button(action: {
//        isProfilePresented = true
//      }, label: {
//        Image(systemName: "person.crop.circle")
//      }))
//      
//      if let selectedRepo = selectedRepo {
//        EmptyNavigationLink(destination: RepoDetailsView(inputRepo: selectedRepo), selectedItem: $selectedRepo)
//      }
//    }
//    .fullScreenCover(isPresented: $isProfilePresented, content: {
//      AuthCoordinator(username: username)
//    })
//  }
//  
//  private func tapOnLinkAction(url: URL) {
//    openURL(url)
//  }
//}

//
//
//import SwiftUI
//
//struct EmptyNavigationLink<Destination>: View where Destination: View {
//    let destination: Destination
//    let isActive: Binding<Bool>
//    
//    init(destination: Destination, isActive: Binding<Bool>) {
//        self.destination = destination
//        self.isActive = isActive
//    }
//    
//    init<T>(destination: Destination, selectedItem: Binding<T?>) {
//        self.destination = destination
//        self.isActive = selectedItem.map(valueToMappedValue: { $0 != nil }, mappedValueToValue: { _ in nil })
//    }
//    
//    var body: some View {
//        NavigationLink(
//            destination: destination,
//            isActive: isActive,
//            label: {
//                EmptyView()
//            })
//    }
//}
//
//
//
//
//import SwiftUI
//
//extension Binding {
//    func map<MappedValue>(
//        valueToMappedValue: @escaping (Value) -> MappedValue,
//        mappedValueToValue: @escaping (MappedValue) -> Value
//    ) -> Binding<MappedValue> {
//        Binding<MappedValue>.init { () -> MappedValue in
//            return valueToMappedValue(wrappedValue)
//        } set: { mappedValue in
//            wrappedValue = mappedValueToValue(mappedValue)
//        }
//    }
//    
//    func onSet(_ action: @escaping (Value) -> Void) -> Binding<Value> {
//        return Binding { () -> Value in
//            return wrappedValue
//        } set: { value in
//            action(value)
//            wrappedValue = value
//        }
//    }
//}
//
//func ??<T>(binding: Binding<T?>, fallback: T) -> Binding<T> {
//    return Binding(get: {
//        binding.wrappedValue ?? fallback
//    }, set: {
//        binding.wrappedValue = $0
//    })
//}
