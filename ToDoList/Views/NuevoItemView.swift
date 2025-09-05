//
//  NuevosItemsView.swift
//  ToDoList
//
//  Created by Alondra Olvera on 10/06/25.
//

import SwiftUI

struct NuevoItemView: View {
    
    @StateObject var viewModel = NuevoItemViewModel()
    @Binding var newItemPresented: Bool
    
    var body: some View {
        VStack{
            Text("Nuevo item")
                .font(.system(size: 32))
                .bold()
                .padding(.top, 100)
            
            Form{
                //Title
                TextField("Titulo", text: $viewModel.titulo)
                
                //Due Date
                DatePicker("Empieza", selection: $viewModel.empieza)
                
                DatePicker("Termina", selection: $viewModel.termina)
                
                Button {
                    if viewModel.canSave{
                        viewModel.save()
                        newItemPresented = false
                    }else{
                        viewModel.showAlert = true
                    }
                } label: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .foregroundColor(Color.blue)
                        
                        Text("Guardar")
                            .foregroundColor(Color.white)
                            .bold()
                    }
                    .frame(width: UIScreen.main.bounds.width-80, height: 45)
                    .padding(.vertical, 10)
                }
                .alert(isPresented: $viewModel.showAlert){
                    Alert(title: Text("Error"), message: Text("Por favor llena todos los campos")
                    )
                }
            }
        }
    }
}

#Preview {
    NuevoItemView(newItemPresented: Binding(get: {
        return true
    }, set: { _ in
        
    }))
}
