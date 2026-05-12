//
//  FirestoreDemo_MoviesApp.swift
//  FirestoreDemo_Movies
//
//  Created by Jupiter on 2023-10-11.
//

import SwiftUI
import Firebase
import FirebaseFirestore

@main
struct FirestoreDemo_MoviesApp: App {
    
    init() {
        FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            LaunchView()
        }
    }
}
