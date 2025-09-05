//
//  ToDoListItem.swift
//  ToDoList
//
//  Created by Alondra Olvera on 10/06/25.
//

import Foundation

struct ToDoListItem: Codable, Identifiable{
    let id: String
    let titulo: String
    let empieza: TimeInterval
    let termina: TimeInterval
    var isDone: Bool
    
    mutating func setDone(_ state: Bool){
        isDone = state
    }
}
