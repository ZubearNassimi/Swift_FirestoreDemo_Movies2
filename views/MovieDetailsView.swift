//
//  MovieDetailsView.swift
//  CoreDataDemo
//
//  Created by Jupiter on 2023-10-05.
//

import SwiftUI

struct MovieDetailsView: View {
    
    @EnvironmentObject var dbHelper : FireDBHelper
    var selectedMovieIndex : Int = -1
    
    @State private var title : String = ""
    @State private var productionHouse : String = ""
    @State private var tfRunTime : String = ""
    @State private var tfReleaseYear : String = ""
    @State private var inTheater : Bool = false
    @State private var rating : Float = 1.0
    
    private var runTime : Int {
        return Int(self.tfRunTime) ?? 0
    }
    
    private var releaseYear : Int {
        return Int(self.tfReleaseYear) ?? 0
    }
    
    var body: some View {
        
        VStack{
            Form{
                
                TextField("Title", text: self.$title)
                    .font(.title3)
                    .textFieldStyle(.roundedBorder)
                    .padding(5)
                
                TextField("Production House", text: self.$productionHouse)
                    .font(.title3)
                    .textFieldStyle(.roundedBorder)
                    .padding(5)
                
                TextField("Run time (minutes)", text: self.$tfRunTime)
                    .font(.title3)
                    .textFieldStyle(.roundedBorder)
                    .padding(5)
                
                TextField("Release Year (YYYY)", text: self.$tfReleaseYear)
                    .font(.title3)
                    .textFieldStyle(.roundedBorder)
                    .padding(5)
                
                Toggle("In theater now ?", isOn: self.$inTheater)
                    .padding(5)
                
                Text("Rating : ")
                Slider(value: self.$rating, in: 1...10, step: 0.5)
                    .padding(5)
                
            }//Form
            .autocorrectionDisabled(true)
            
            
            Spacer()
            
            Button{
                //if all the data is valid, save the movie in DB
                self.updateMovie()
                
                //otherwise, show appropriate message to user for data correction
                
            }label: {
                Text("Update/Save Info")
                    .font(.title2)
            }
            .buttonStyle(.borderedProminent)
            
        }//VStack
        .onAppear(){
            
            
            //show existing movie info on the form
            self.title = self.dbHelper.movieList[selectedMovieIndex].title ?? "NA"
            self.productionHouse = self.dbHelper.movieList[selectedMovieIndex].productionHouse ?? "NA"
            self.tfRunTime = "\(self.dbHelper.movieList[selectedMovieIndex].runTime ?? 0)"
            self.tfReleaseYear = "\(self.dbHelper.movieList[selectedMovieIndex].releaseYear)"
            self.rating = self.dbHelper.movieList[selectedMovieIndex].rating ?? 0.0
            self.inTheater = self.dbHelper.movieList[selectedMovieIndex].inTheater
        }
        .onDisappear(){
            print(#function, "Detail View is disappearing")
            //reset the data or back up the data to DB
        }
        
        .navigationTitle("Movie Details")
        .navigationBarTitleDisplayMode(.inline)

        
    }//body
    
    private func updateMovie(){
        
        //comment the lines you dont want updated in FireDB.
        
        //update the object with new details from the form
//        self.dbHelper.movieList[selectedMovieIndex].title = self.title
        self.dbHelper.movieList[selectedMovieIndex].productionHouse = self.productionHouse
        self.dbHelper.movieList[selectedMovieIndex].releaseYear = self.releaseYear
//        self.dbHelper.movieList[selectedMovieIndex].runTime = self.runTime
        self.dbHelper.movieList[selectedMovieIndex].rating = self.rating
//        self.dbHelper.movieList[selectedMovieIndex].inTheater = self.inTheater
        
        //save to database
        self.dbHelper.updateMovie(indexToUpdate: selectedMovieIndex)
    }
}

//struct MovieDetailsView_Previews: PreviewProvider {
//    static var previews: some View {
//        MovieDetailsView()
//    }
//}
