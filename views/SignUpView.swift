//
//  SignUpView.swift
//  FirestoreDemo_Movies
//
//  Created by Zubear Nassimi on 2023-11-23.
//

import SwiftUI
import FirebaseAuth

struct SignUpView: View {
    
    @Binding var rootView : RootView
    
    @State private var email : String = "user1@gmail.com"
    @State private var password : String = "pass1234"
    
    var body: some View {
        VStack{
            
            Form{
                TextField("email address ", text: $email)
                    .autocorrectionDisabled(true)
                    .textInputAutocapitalization(.never)
                
                SecureField("password ", text: $password)
                    .autocorrectionDisabled(true)
                    .textInputAutocapitalization(.never)
                
                Button(action: {
                    //validate inputs
                    
                    //create account using firebaseAuth
                    self.createAccount()
                }){
                    Text("Create Account")
                }
                .buttonStyle(.borderedProminent)
            }//form
            
            Spacer()
        }//VStack
        .padding()
    }//body
    
    private func createAccount(){
        Auth.auth().createUser(withEmail: self.email, password: self.password){ authResult, error in
            guard let result = authResult else{
                print(#function, "Unable to create user due to error : \(error)")
                return
            }
            print(#function, "authResult: \(authResult)")
            
            switch(authResult){
            case .none:
                print(#function, "Account creation denied")
            case .some(_):
                print(#function, "Account creation successful")
                
                if (authResult != nil){
                    print(#function, "user info Email : \(authResult!.user.email)")
                }
                
                UserDefaults.standard.set(authResult!.user.email, forKey: "KEY_EMAIL")
                
                self.rootView = .main
                
                //optionally - create User document in the firestore which can have all the profile information
                //profile screen will allow the user to enter or update profile information.
            }
        }
    }//func createAccount
    
}//struct

//#Preview {
//    SignUpView()
//}
