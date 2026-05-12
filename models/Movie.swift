//
//  Movie.swift
//  FirestoreDemo_Movies
//
//  Created by Jupiter on 2023-10-11.
//

import Foundation
import FirebaseFirestoreSwift

struct Movie : Identifiable, Hashable, Codable{
    
    @DocumentID var id : String? = UUID().uuidString
    
    var title : String
    var productionHouse : String
    var runTime : Int?
    var releaseYear : Int
    var inTheater : Bool
    var rating : Float?
    
    
    init(){
        self.title = "NA"
        self.productionHouse = "NA"
        self.runTime = 0
        self.releaseYear = 1900
        self.inTheater = false
        self.rating = 0.0
    }
    
    init(title: String, productionHouse: String, runTime: Int, releaseYear: Int, inTheater: Bool, rating: Float){
        self.title = title
        self.productionHouse = productionHouse
        self.runTime = runTime
        self.releaseYear = releaseYear
        self.inTheater = inTheater
        self.rating = rating
    }
}
