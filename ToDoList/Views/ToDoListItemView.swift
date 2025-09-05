//
//  ToDoListItemView.swift
//  ToDoList
//
//  Created by Alondra Olvera on 10/06/25.
//

import SwiftUI

struct ToDoListItemView: View {
    @StateObject var viewModel = ToDoListItemViewModel()
    let item: ToDoListItem
    
    var body: some View {
        HStack{
            VStack(alignment: .leading){
                Text(item.titulo)
                    .font(.body)
                Text("\(Date(timeIntervalSince1970: item.empieza).formatted(date: .abbreviated, time: .shortened))")
                    .font(.footnote)
                    .foregroundColor(Color(.secondaryLabel))
            }
            Spacer()
            
            Button{
                viewModel.toggleIsDone(item: item)
            }label:{
                Image(systemName: item.isDone ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(Color.blue)
            }
            
        }
    }
}

#Preview {
    ToDoListItemView(item: .init(
        id: "123",
        titulo: "Get milk",
        empieza: Date().timeIntervalSince1970,
        termina: Date().timeIntervalSince1970,
        isDone: false
    ))
}
