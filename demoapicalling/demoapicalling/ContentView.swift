//
//  ContentView.swift
//  demoapicalling
//
//  Created by Md Shakhawat Hossen on 13/5/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = UserViewModel()
    
    var body: some View {
        NavigationView {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading Users...")
                } else {
                    List(viewModel.users) { user in
                        //UserRow(user: user)
                        NavigationLink(destination: UserTodosView(userId: user.id)) {
                            UserCardView(user: user)
                        }
                        
                    }
                }
            }
            .navigationTitle("Contacts")
            .task {
                await viewModel.fetchUsers()
            }
        }
    }
}

#Preview {
    ContentView()
}
