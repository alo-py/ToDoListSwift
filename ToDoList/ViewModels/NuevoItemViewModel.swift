//
//  NuevosItemsViewModel.swift
//  ToDoList
//
//  Created by Alondra Olvera on 10/06/25.
//

import FirebaseAuth
import FirebaseFirestore
import Foundation

class NuevoItemViewModel: ObservableObject {
    @Published var titulo = ""
    @Published var empieza = Date()
    @Published var termina = Date()
    @Published var showAlert = false

    init(){}
    
    func save(){
        guard canSave else {
        //Get current user id
            return
        }
        
        guard let uId = Auth.auth().currentUser?.uid else {
            return
        }
            
        //Create model
        let newId = UUID().uuidString
        let newItem = ToDoListItem(id: newId, titulo: titulo, empieza: empieza.timeIntervalSince1970, termina: termina.timeIntervalSince1970, isDone: false)
            
            
        //Save model
        let db = Firestore.firestore()
        db.collection("users")
            .document(uId)
            .collection("items")
            .document(newId)
            .setData(newItem.asDictionary())
            
}
    
    var canSave: Bool {
        guard !titulo.trimmingCharacters(in: .whitespaces).isEmpty else {
            return false
        }
        
        guard empieza >= Date().addingTimeInterval(-86400) else {
            return false
        }
        
        guard termina >= Date().addingTimeInterval(-86400) else {
            return false
        }
        
        return true
    }
}
