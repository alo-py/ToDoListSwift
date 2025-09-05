//
//  User.swift
//  ToDoList
//
//  Created by Alondra Olvera on 10/06/25.
//

import Foundation

struct User: Codable {
    let id: String
    let nombre: String
    let email: String
    let joined: TimeInterval
}
