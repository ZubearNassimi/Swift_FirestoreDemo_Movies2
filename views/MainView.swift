//
//  MainView.swift
//  CoreDataDemo
//
//  Created by Jupiter on 2023-10-02.
//

import SwiftUI
import FirebaseAuth

struct MainView: View {
    
    @Binding var rootView : RootView
    
    @EnvironmentObject var dbHelper : FireDBHelper
    
    @State private var searchText : String = ""
    
    var body: some View {
//        NavigationView{
            VStack{
                List{
                    ForEach(self.dbHelper.movieList.enumerated().map({$0}), id : \.element.self){ index, movie in
                        
                        NavigationLink{
                            MovieDetailsView(selectedMovieIndex: index).environmentObject(self.dbHelper)
                        }label: {
                            
                            HStack{
                                Text(movie.title ?? "NA")
                                    .bold()
                                
                                Text("(\(movie.releaseYear))")
                            }//HStack
                        }//NavigationLink
                        
                    }//ForEach
                    .onDelete(perform: { indexSet in
                        
                        for index in indexSet{
                            //perform the change in DB
                            self.dbHelper.deleteMovie(indexToDelete : index)
                        }
                    })
                }//List
                .searchable(text: self.$searchText, prompt: "Search by movie title")
                .onChange(of: self.searchText){ _ in
                    
                    print(#function, "searchText : \(self.searchText)")
                    
                    self.dbHelper.movieList.removeAll()

                    if (self.searchText.isEmpty){
                        self.dbHelper.retrieveAllMovies()
                    }else{
                        //reset the movieList to show only the result from search operation
                        self.dbHelper.searchMovieByName(searchText: self.searchText)
                    }
                }
            }//VStack
            .toolbar{
                ToolbarItem(placement: .navigationBarTrailing){
                    NavigationLink{
                        AddMovieView().environmentObject(self.dbHelper)
                    }label: {
                        Image(systemName: "plus.app")
                    }//NavigationLink
                }//ToolbarItem
                
                ToolbarItem(placement: .navigationBarTrailing){
                    Button{
                        self.logout()
                    }label: {
                        Image(systemName: "rectangle.portrait.and.arrow.forward")
                    }
                }//ToolbarItem
                
//                ToolbarItem(placement: .navigationBarTrailing){
//                    Button{
//                        //sort based on release year
//                    }label: {
//                        Image(systemName: "calendar")
//                    }//NavigationLink
//                }//ToolbarItem
                
            }//toolbar
            
            .navigationTitle("Movie Collection")
            .navigationBarTitleDisplayMode(.inline)
//        }//NavigationStack
        .onAppear{
            self.dbHelper.movieList.removeAll()
            self.dbHelper.retrieveAllMovies()
        }
        .onDisappear{
            //perform any operation when the view disappears from screen
            //when view is removed from the foreground
        }//on disappear
    }//body
    
    private func logout(){
        do{
            try Auth.auth().signOut()
            
            self.rootView = .login
        }catch let err as NSError{
            print(#function, "Unable to sign out : \(err)")
        }
    }
    
    private func testDisappear(){
        
    }
    
}//struct

//struct MainView_Previews: PreviewProvider {
//    static var previews: some View {
//        MainView()
//    }
//}
