//
//  RegistroViewModel.swift
//  ToDoList
//
//  Created by Alondra Olvera on 10/06/25.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore

class RegistroViewModel: ObservableObject {
    @Published var nombre = ""
    @Published var email = ""
    @Published var password = ""
    
    init(){}
    
    func registrar(){
        guard validar() else {
            return
        }
        
        Auth.auth().createUser(withEmail: email, password: password){ [weak self] result, error in
            guard let userId = result?.user.uid else {
                return
            }
            
            self?.insertarUserRecord(id: userId)
        }
    }
    
    private func insertarUserRecord(id: String){
        let nuevoUsuario = User(id: id,
                                nombre: nombre,
                                email: email,
                                joined: Date().timeIntervalSince1970)
        
        let db = Firestore.firestore()
        db.collection("users")
            .document(id)
            .setData(nuevoUsuario.asDictionary())
    }
    
    
    
    private func validar() -> Bool{
        guard !nombre.trimmingCharacters(in: .whitespaces).isEmpty,
              !email.trimmingCharacters(in: .whitespaces).isEmpty,
              !password.trimmingCharacters(in: .whitespaces).isEmpty else {
            return false
        }
        
        guard email.contains("@") && email.contains(".") else {
            return false
        }
        
        guard password.count >= 6 else {
            return false
        }
        
        return true  
    }
    
}
