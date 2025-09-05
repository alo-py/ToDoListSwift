//
//  ContentView.swift
//  ToDoList
//
//  Created by Alondra Olvera on 10/06/25.
//

import SwiftUI
import FirebaseAuth

struct MainView: View {
    
    @StateObject var viewModel = MainViewModel()
    
    var body: some View {
        if viewModel.isSignedIn, !viewModel.currentUserId.isEmpty {
            accountView
        }else{
            LoginView()
        }
    }
    
    @ViewBuilder
    var accountView: some View {
        TabView {
            // Vista de la pestaña "Home"
            ToDoListView(userId: viewModel.currentUserId)
                .tabItem {
                    Label("Home", systemImage: "house")
                }
            
            // Vista de la pestaña "Salir"
            VStack {
                Text("¿Seguro que deseas salir?")
                    .font(.body)
                    .padding()

                Button(action: {
                    do{
                        try Auth.auth().signOut()
                    }catch{
                        print(error)
                    }
                }) {
                    Text("Salir")
                        .font(.headline)
                        .padding()
                        .background(Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .padding()
            }
            .tabItem {
                Label("Salir", systemImage: "rectangle.portrait.and.arrow.right.fill")
            }
        }

    }
}

#Preview {
    MainView()
}
