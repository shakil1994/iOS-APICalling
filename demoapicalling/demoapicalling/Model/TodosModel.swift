//
//  TodosModel.swift
//  demoapicalling
//
//  Created by Md Shakhawat Hossen on 13/5/26.
//

import SwiftUI
import Foundation

struct TodosModel: Identifiable, Codable {
    let userId: Int    // Must be exactly "userId"
    let id: Int
    let title: String
    let completed: Bool
}
