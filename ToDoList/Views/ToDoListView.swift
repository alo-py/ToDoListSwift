//
//  ToDoListItemsView.swift
//  ToDoList
//
//  Created by Alondra Olvera on 10/06/25.
//

import FirebaseFirestoreSwift
import FirebaseAuth
import SwiftUI

struct ToDoListView: View {
    
    @StateObject var viewModel: ToDoListViewModel
    @FirestoreQuery var items: [ToDoListItem]

    init(userId: String){
        self._items = FirestoreQuery(collectionPath: "users/\(userId)/items")
        self._viewModel = StateObject(wrappedValue: ToDoListViewModel(userId: userId))
    }
    
    var body: some View {
        NavigationView{
            VStack{
                List(items){ item in
                    ToDoListItemView(item: item)
                        .swipeActions{
                            Button("Delete"){
                                viewModel.delete(id: item.id)
                            }
                            .tint(.red)
                        }
                }
                .listStyle(PlainListStyle())
                
            }
            .navigationTitle("To Do List")
            .toolbar{
                Button {
                    viewModel.mostrarNuevoItemView = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $viewModel.mostrarNuevoItemView){
                NuevoItemView(newItemPresented: $viewModel.mostrarNuevoItemView)
            }
    
        }
    }
}

#Preview {
    ToDoListView(userId: "jRSxJASvPdcZnVOuzqpVX2UamCu1")
}
