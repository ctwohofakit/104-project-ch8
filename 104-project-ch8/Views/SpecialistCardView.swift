//
//  SpecialistCardView.swift
//  104-project-ch8
//
//  Created by Kit Sitou on 4/23/26.
//

import SwiftUI

struct SpecialistCardView: View {
//    let name:String
//    let specialty:String
//    let lowerP:Double
//    let higherP:Double
    
//    var specialist1 = Specialist(icon:"person", name: "Tommy", specialty: "Nail", lowerPrice: 10.00, higherPrice: 25.00, rating: 3.6)
    
    let specialist: Specialist
    
    
    
    
    var body: some View {
        NavigationStack{
            HStack{
                Image(specialist.icon)
                    .resizable()
                    .scaledToFit()
//                    .frame(width:20, height:20)
//                    .padding()
                    .background(Color("main"))
                    .clipShape(.circle)
                    .foregroundStyle(Color("sec"))
                
                VStack(alignment: .leading){
                    Text(specialist.name)
                        .font(.headline)
                        .foregroundStyle(.blue)
                    Text(specialist.specialty)
                        .font(.headline)
                    Text("$\(specialist.lowerPrice, specifier:"%.2f")- $\(specialist.higherPrice, specifier:"%.2f")")
                        .font(.footnote).bold()
                    
                    
                }
                Spacer()
                
                VStack(alignment: .center){
                    HStack{
                        Image(systemName: "star.fill")
                            .foregroundStyle(.yellow)
                        Text("\(specialist.rating, specifier:"%.1f")")
                    }

                    NavigationLink(destination: BookAppointmnetView()) {
                        Button("Book"){
                        }.disabled(true)
                        .foregroundStyle(.white).bold()
                        .frame(width:70, height:30)
                        .background(Color("main"))
                        .cornerRadius(10)
                    }
                }
                
            }
            .padding()
            .frame(width:350, height:90)
            .background(.white)
            .cornerRadius(10)
            
            
            
            
        }
        
    }
}

#Preview {
    SpecialistCardView(
        specialist:Specialist(
            icon:"people2",
            name: "Tommy",
            specialty: "Nail",
            lowerPrice: 10.00,
            higherPrice: 25.00,
            rating: 3.6
        )
    )
}
