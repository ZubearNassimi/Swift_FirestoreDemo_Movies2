//
//  DBHelper.swift
//  CoreDataDemo
//
//  Created by Jupiter on 2023-09-28.
//

import Foundation
import FirebaseFirestore

class FireDBHelper : ObservableObject{
    
    @Published var movieList = [Movie]()
    
    private static var shared : FireDBHelper?
    private var db : Firestore
    
    // Users ----> Movies
    private let COLLECTION_MOVIES = "Movies"
    private let COLLECTION_USERS = "Users"
    private let ATTRIBUTE_TITLE = "title"
    private let ATTRIBUTE_HOUSE = "productionHouse"
    private let ATTRIBUTE_IN_THEATER = "inTheater"
    private let ATTRIBUTE_RUN_TIME = "runTime"
    private let ATTRIBUTE_YEAR = "releaseYear"
    private let ATTRIBUTE_RATING = "rating"
    
    private init(database : Firestore){
        self.db = database
    }//init
    
    static func getInstance() -> FireDBHelper{
        
        if(self.shared == nil){
            self.shared = FireDBHelper(database: Firestore.firestore())
        }
        
        return self.shared!
    }//getInstance function
    
    
    func insertMovie(movie : Movie){
        let loggedInUserEmail = UserDefaults.standard.string(forKey: "KEY_EMAIL") ?? "NA"
        
        do{
            if (loggedInUserEmail != "NA"){
                try self.db
                    .collection(self.COLLECTION_USERS)
                    .document(loggedInUserEmail)
                    .collection(self.COLLECTION_MOVIES)
                    .addDocument(from: movie)
            }else{
                print(#function, "Unable to create movie. you must login first")
            }
            
        }catch let err as NSError{
            print(#function, "Unable to insert due to error : \(err)")
        }
    }//insertMovie function
    
    func updateMovie(indexToUpdate : Int){
        let loggedInUserEmail = UserDefaults.standard.string(forKey: "KEY_EMAIL") ?? "NA"

        //to update the document
        //setData() - will update the entire document
        //or updateData() - can update selected field in the document
        
        let documentID = self.movieList[indexToUpdate].id!
        
//        do{
//            try self.db
//                .collection(COLLECTION_NAME)
//                .document(documentID)
//                .setData(from: self.movieList[indexToUpdate])
//            
//            print(#function, "Document succesfully overwritten with updated values")
//        }catch let err as NSError{
//            print(#function, "Unable to set document with updated data due to error : \(err)")
//        }
        
        self.db
            .collection(COLLECTION_USERS)
            .document(loggedInUserEmail)
            .collection(COLLECTION_MOVIES)
            .document(documentID)
            .updateData([
                ATTRIBUTE_YEAR: self.movieList[indexToUpdate].releaseYear,
                ATTRIBUTE_RATING: self.movieList[indexToUpdate].rating,
                ATTRIBUTE_HOUSE: self.movieList[indexToUpdate].productionHouse
            ]){error in
                if let err = error {
                    print(#function, "Unable to update document due to error : \(err)")
                }else{
                    print(#function, "Document succesfully updated")
                }
            }
        
    }//updateMovie function
    
    func deleteMovie(indexToDelete : Int){
        let loggedInUserEmail = UserDefaults.standard.string(forKey: "KEY_EMAIL") ?? "NA"

        
        let documentID = self.movieList[indexToDelete].id!

        self.db
            .collection(COLLECTION_USERS)
            .document(loggedInUserEmail)
            .collection(self.COLLECTION_MOVIES)
            .document(documentID)
            .delete{ error in
                if let err = error{
                    print(#function, "Unable to delete due to error : \(err)")
                }else{
                    print(#function, "Document deleted successfully")
                } //ifElse
            } //delete
    }// deleteMovie function
    
    func searchMovieByName(searchText : String){
        let loggedInUserEmail = UserDefaults.standard.string(forKey: "KEY_EMAIL") ?? "NA"

        do{
            self.db
                .collection(COLLECTION_USERS)
                .document(loggedInUserEmail)
                .collection(self.COLLECTION_MOVIES)
//                .whereField(ATTRIBUTE_TITLE, isGreaterThanOrEqualTo: searchText)
                .whereField(ATTRIBUTE_TITLE, isEqualTo: searchText)
//                .whereField(ATTRIBUTE_RATING, isGreaterThan: 4.0)
//                .whereField(ATTRIBUTE_TITLE, in: [searchText, "A", "Another"])
                .order(by: ATTRIBUTE_YEAR, descending: true)

                .addSnapshotListener( { (querySnapshot, error) in
                guard let result = querySnapshot else{
                    print(#function, "No snapshot obtained due to error : \(error)")
                    return
                }//else
                
                print(#function, "result querySnapshot : \(result)")
                
                result.documentChanges.forEach{ (docChange) in
                    do{
                        //Obtain the Movie object from document
                        let movie = try docChange.document.data(as: Movie.self)
                        
                        print(#function, "Movie retrieved : id : \(movie.id), title: \(movie.title)")
                        
                        if docChange.type == .added{
                            print(#function, "New document is added : \(movie.title)")
                            self.movieList.append(movie)
                        }
                        
                        if docChange.type == .modified{
                            print(#function, "New document is updated : \(movie.title)")
                            
                        }
                        
                        if docChange.type == .removed{
                            print(#function, "New document is removed : \(movie.title)")
                            
                        }
                        
                    }catch let err as NSError{
                        print(#function, "No snapshot obtained due to error : \(error)")
                    }//catch
                }//forEach
            })//snapShotListener
            
        }catch let err as NSError{
            print(#function, "Unable to retrieve due to error : \(err)")
        }//catch
    }
    
    func retrieveAllMovies(){
        let loggedInUserEmail = UserDefaults.standard.string(forKey: "KEY_EMAIL") ?? "NA"

        
        do{
            self.db
                .collection(COLLECTION_USERS)
                .document(loggedInUserEmail)
                .collection(self.COLLECTION_MOVIES).addSnapshotListener( { (querySnapshot, error) in
                guard let result = querySnapshot else{
                    print(#function, "No snapshot obtained due to error : \(error)")
                    return
                }//else
                print(#function, "result querySnapshot : \(result)")
                
                //search the movieList before getting all the data again
//                self.movieList.removeAll()
                
                result.documentChanges.forEach{ (docChange) in
                    do{
                        //Obtain the Movie object from document
                        let movie = try docChange.document.data(as: Movie.self)
                        
                        print(#function, "Movie retrieved : id : \(movie.id), title: \(movie.title)")
                        
                        //check if the document that has changed exists in the curent list of movies
                        let matchedIndex = self.movieList.firstIndex(where: { ( $0.id?.elementsEqual(docChange.document.documentID))! })
                        
                        if docChange.type == .added{
                            print(#function, "New document is added : \(movie.title)")
                            //if the object is still in the list
                            if (matchedIndex != nil){
                                //the object is already in the list
                                //do nothing
                            }else{
                                self.movieList.append(movie)
                            }
                        }
                        
                        if docChange.type == .modified{
                            if (matchedIndex != nil){
                                print(#function, "New document is updated : \(movie.title)")
                            }
                        }
                        
                        if docChange.type == .removed{
                            if (matchedIndex != nil){
                                print(#function, "New document is removed : \(movie.title)")
                            }
                        }
                        
                    }catch let err as NSError{
                        print(#function, "No snapshot obtained due to error : \(error)")
                    }//catch
                }//forEach
            })//snapShotListener
            
        }catch let err as NSError{
            print(#function, "Unable to retrieve due to error : \(err)")
        }//catch
    }//retrieveAllMovies function
}//class
