//
//  UserViewModel.swift
//  demoapicalling
//
//  Created by Md Shakhawat Hossen on 13/5/26.
//

import SwiftUI
import Foundation
internal import Combine

@MainActor
class UserViewModel: ObservableObject {
    @Published var users: [UserModel] = []
    @Published var isLoading = false
    
    func fetchUsers() async {
        guard let url = URL(string: APIConstants.users) else { return }
        
        isLoading = true
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decodedUsers = try JSONDecoder().decode([UserModel].self, from: data)
            self.users = decodedUsers
            isLoading = false
        } catch {
            print("Error fetching data: \(error)")
            isLoading = false
        }
    }
}
