//
//  SpecialistClass.swift
//  104-project-ch8
//
//  Created by Kit Sitou on 4/25/26.
//

import Foundation


class Specialist:Identifiable{
    let id = UUID()
    var icon: String
    var name: String
    var specialty:String
    var lowerPrice:Double
    var higherPrice:Double
    var rating:Double
    
    init(icon:String, name: String, specialty: String, lowerPrice: Double, higherPrice: Double, rating: Double) {
        self.icon = icon
        self.name = name
        self.specialty = specialty
        self.lowerPrice = lowerPrice
        self.higherPrice = higherPrice
        self.rating = rating
    }
    
        
}
