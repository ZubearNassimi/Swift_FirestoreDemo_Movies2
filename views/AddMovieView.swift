//
//  AddMovieView.swift
//  CoreDataDemo
//
//  Created by Jupiter on 2023-09-28.
//

import SwiftUI

struct AddMovieView: View {
    
    @EnvironmentObject var dbHelper : FireDBHelper
    @Environment(\.dismiss) var dismiss
    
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
                self.addMovie()
                
                //otherwise, show appropriate message to user for data correction
                
            }label: {
                Text("Add Movie")
                    .font(.title2)
            }
            .buttonStyle(.borderedProminent)
            
        }//VStack
        
        .navigationTitle("Movie Info")
        .navigationBarTitleDisplayMode(.inline)
    }//body
    
    private func addMovie(){
        
        //create object of Movie using user inputs
        let newMovie = Movie(title: self.title, productionHouse: self.productionHouse, runTime: self.runTime, releaseYear: self.releaseYear, inTheater: self.inTheater, rating: self.rating)

        //save to DB
        self.dbHelper.insertMovie(movie: newMovie)
        
        //go back to previous screen
        dismiss()
        
    }
}//struct

struct AddMovieView_Previews: PreviewProvider {
    static var previews: some View {
        AddMovieView().environmentObject(FireDBHelper.getInstance())
    }
}
