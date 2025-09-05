//
//  ToDoListItemViewModel.swift
//  ToDoList
//
//  Created by Alondra Olvera on 10/06/25.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore

/// ViewModel para un solo item de la lista (cada fila en la lista)
class ToDoListItemViewModel: ObservableObject {
    init(){
    }
    
    func toggleIsDone(item: ToDoListItem){
        var itemCopy = item
        itemCopy.setDone(!item.isDone)
        
        guard let uid = Auth.auth().currentUser?.uid else {
            return
        }
        
        let db = Firestore.firestore()
        db.collection("users")
            .document(uid)
            .collection("items")
            .document(itemCopy.id)
            .setData(itemCopy.asDictionary())
        
        
    }
    
}

