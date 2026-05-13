//
//  UserCardView.swift
//  demoapicalling
//
//  Created by Md Shakhawat Hossen on 13/5/26.
//

import SwiftUI

struct UserCardView: View {
    let user: UserModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header: Name and Username
            HStack {
                VStack(alignment: .leading) {
                    Text(user.name)
                        .font(.title3)
                        .bold()
                    Text("@\(user.username.lowercased())")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                Spacer()
                Image(systemName: "person.circle.fill")
                    .resizable()
                    .frame(width: 40, height: 40)
                    .foregroundColor(.blue.opacity(0.7))
            }
            
            Divider()
            
            // Details Section
            VStack(alignment: .leading, spacing: 8) {
                Label(user.email, systemImage: "envelope.fill")
                Label(user.phone, systemImage: "phone.fill")
                Label(user.company.name, systemImage: "briefcase.fill")
                    .foregroundColor(.blue)
            }
            .font(.subheadline)
            
            // Footer: Location
            Text("📍 \(user.address.city), \(user.address.street)")
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(.systemBackground)) // Adapts to Dark Mode
        .cornerRadius(15)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}

#Preview {
    UserCardView(user: UserModel(id: 1, name: "Shakil", username: "Shakil123", email: "abc@gmail.com", address: Address(street: "", suite: "", city: "Dhaka", zipcode: "", geo: Geo(lat: "", lng: "")), phone: "01515608038", website: "abc.com", company: Company(name: "Blackbirds", catchPhrase: "", bs: "")))
}
