//
//  LaunchView.swift
//  FirestoreDemo_Movies
//
//  Created by Zubear Nassimi on 2023-11-23.
//

import SwiftUI

struct LaunchView: View {
    
    @State private var rootView : RootView = .login
    let fireDBHelper : FireDBHelper = FireDBHelper.getInstance()
    
    var body: some View {
        NavigationStack{
            switch self.rootView {
            case .login:
                SignInView(rootView: self.$rootView)
            case .main:
                MainView(rootView: self.$rootView).environmentObject(self.fireDBHelper)
            }//switch case
        }//navigationStack
    }//body
}//struct

#Preview {
    LaunchView()
}
