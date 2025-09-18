//
//  Model.swift
//  4_1_Lesson
//
//  Created by Evgeny Mastepan on 17.09.2025.
//

import Foundation

struct User: Codable, Identifiable {
    let id: Int
    let name: String
    let email: String
    let address: Address
}

struct Address: Codable {
    let street: String
    let suite: String
    let city: String
}
