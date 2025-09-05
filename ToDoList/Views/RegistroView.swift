//
//  RegistroScreen.swift
//  ToDoList
//
//  Created by Alondra Olvera on 10/06/25.
//

import SwiftUI
import Lottie

struct RegistroView: View {
    
    @StateObject var viewModel = RegistroViewModel()
    
    var body: some View {
        NavigationView{
            
            VStack{
                //Header
                LottieView(animation: .named("Registro.json"))
                    .playbackMode(.playing(.toProgress(1, loopMode: .loop)))
                    .frame(width: 300, height: 300)
                
                Text("Registro")
                    .font(.system(size: 50))
                    .foregroundColor(Color.black)
                    .bold()
                    .frame(maxWidth: UIScreen.main.bounds.width, alignment: .leading)
                    .padding(.leading, 20)
                
                //Login Form
                
                TextField("Nombre Completo", text: $viewModel.nombre)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal, 20)
                    .autocorrectionDisabled()
                
                TextField("Email", text: $viewModel.email)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal, 20)
                    .autocorrectionDisabled()
                    .autocapitalization(.none)

                SecureField("Contraseña", text: $viewModel.password)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal, 20)
                
                Button {
                    viewModel.registrar()
                } label: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .foregroundColor(Color.blue)
                        
                        Text("Registrar")
                            .foregroundColor(Color.white)
                            .bold()
                    }
                    .frame(width: UIScreen.main.bounds.width-35, height: 50)
                    .padding(.vertical, 20)
                }
                    

                //Create Account
                HStack{
                    Text("¿Ya tienes una cuenta?")
                        .foregroundColor(Color.gray)
                    NavigationLink("Entra aquí", destination: RegistroView())
                }
                .padding(.vertical, 40)
                Spacer()
            }
        }
    }
}

#Preview {
    RegistroView()
}
