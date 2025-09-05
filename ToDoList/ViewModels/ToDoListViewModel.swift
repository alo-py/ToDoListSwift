//
//  ToDoListViewModel.swift
//  ToDoList
//
//  Created by Alondra Olvera on 10/06/25.
//

import FirebaseFirestore
import Foundation

/// ViewModel para vista de lista de items
/// Tab primaria
class ToDoListViewModel: ObservableObject {
    @Published var mostrarNuevoItemView = false
    
    private let userId: String
    
    init(userId: String){
        self.userId = userId
    }
    
    
    func delete(id: String){
        let db = Firestore.firestore()
        
        db.collection("users")
            .document(userId)
            .collection("items")
            .document(id)
            .delete()
    }
}
