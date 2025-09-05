//
//  LoginView.swift
//  ToDoList
//
//  Created by Alondra Olvera on 10/06/25.
//

import SwiftUI
import Lottie

struct LoginView: View {
    
    @StateObject var viewModel = LoginViewModel()
    
    var body: some View {
        
        NavigationView{
            VStack{
                //Header
                LottieView(animation: .named("Bienvenido.json"))
                    .playbackMode(.playing(.toProgress(1, loopMode: .loop)))
                    .frame(width: 300, height: 300)
                
                Text("Login")
                    .font(.system(size: 50))
                    .foregroundColor(Color.black)
                    .bold()
                    .frame(maxWidth: UIScreen.main.bounds.width, alignment: .leading)
                    .padding(.leading, 20)
                
                //Login Form
                
                if !viewModel.errorMessage.isEmpty {
                    Text(viewModel.errorMessage)
                        .foregroundColor(Color.red)
                }
                
                TextField("Email", text: $viewModel.email)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal, 20)
                    .autocorrectionDisabled()
                    .autocapitalization(.none)

                SecureField("Contraseña", text: $viewModel.password)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal, 20)
                
                Button {
                    viewModel.login()
                } label: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .foregroundColor(Color.blue)
                        
                        Text("Entrar")
                            .foregroundColor(Color.white)
                            .bold()
                    }
                    .frame(width: UIScreen.main.bounds.width-35, height: 50)
                    .padding(.vertical, 20)
                }
                    

                //Create Account
                HStack{
                    Text("¿Eres nuevo por aquí?")
                        .foregroundColor(Color.gray)
                    NavigationLink("Registrate", destination: RegistroView())
                }
                .padding(.vertical, 40)
                Spacer()
            }
        }
    }
}


#Preview {
    LoginView()
}
