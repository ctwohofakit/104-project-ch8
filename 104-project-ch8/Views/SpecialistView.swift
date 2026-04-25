//
//  SpecialistView.swift
//  104-project-ch8
//
//  Created by Kit Sitou on 4/23/26.
//

import SwiftUI



struct SpecialistView: View {
    var body: some View {
        //Navigation container for the screen -To move to other view
        let specialistList: [Specialist] = [
            Specialist(
                    icon:"people5",
                    name: "Loren",
                    specialty: "Nails",
                    lowerPrice: 10.00,
                    higherPrice: 25.00,
                    rating: 4.0
            ),
            
            Specialist(
                    icon:"people3",
                    name: "Tommy",
                    specialty: "Hair",
                    lowerPrice: 65.00,
                    higherPrice: 75.00,
                    rating: 4.8
            ),
            
            Specialist(
                    icon:"people4",
                    name: "Debbie",
                    specialty: "Lashes",
                    lowerPrice: 25.00,
                    higherPrice: 35.00,
                    rating: 4.2
            ),
            
            Specialist(
                    icon:"people2",
                    name: "Lancey",
                    specialty: "Nails",
                    lowerPrice: 30.00,
                    higherPrice: 45.00,
                    rating: 4.5
            )
        ]
        
        
        
        
        
        
        NavigationStack{
        
            
            //background of the view
            ZStack{
                Color("main")
                    .ignoresSafeArea()
                
                VStack(spacing: 35){
                    //MARK: -Title and Search Box
                    VStack(spacing: 20){
                        Spacer()
                        Text("Find Your \nBeauty Speicalist!")
                            .font(.title)
                            .foregroundStyle(.white)
                            .bold()
                            .multilineTextAlignment(.center)
                        
                        TextField("Lashes...", text: .constant(""))
                            .padding(7)
                            .background(.white)
                            .cornerRadius(4)
                            .padding(.horizontal,40)
                    }.frame(height:200)
          

//                    ZStack{
                        
//                        Color("sec")
//                            .ignoresSafeArea()
//                            .clipShape(
//                                .rect(topLeadingRadius: 60,
//                                      topTrailingRadius: 60,
//                                     )
//                            )
                        
                        //MARK: -Mide to Bottom Section
                        VStack(spacing: 20){
                          
                            
                            //MARK: -Categories cards
                            //categories
                            VStack{
                                HStack{
                                    Text("Categories")
                                        .font(.title2).bold()
                                    
                                    Spacer()
                                    
                                    NavigationLink(destination: AllCategoriesView()) {
                                        Text("See All")
                                            .font(.headline)
                                    }
                                }
                   //END: hstack
                                
                                ScrollView(.horizontal, showsIndicators: false){
                                    HStack(spacing: 15){
                                        CategoryCard(icon:"eye.fill", title:"Lashes")
                                        CategoryCard(icon:"wind", title:"Hair")
                                        CategoryCard(icon:"hand.raised.fingers.spread.fill",title:"Nails")
                                        CategoryCard(icon:"eyebrow",title:"Eyebrowns")
                                        //                                    CategoryCard(icon:)
                                        
                                    }
                                }
                            }.padding(.horizontal, 30)
                            
                            VStack(alignment: .leading){
                                Text("Top Specalists")
                                    .font(.title2.bold())
                                
                                ScrollView(.vertical, showsIndicators: false){
                                    VStack(spacing:20){
                                        ForEach(specialistList){ specialist in
                                        SpecialistCardView(specialist: specialist)
                                        
                                        }
                                    }
                                    
                                    
                                    
//                                    SpecialistCardView(
//                                        specialist:Specialist(
//                                            icon:"person",
//                                            name: "Tommy",
//                                            specialty: "Nail",
//                                            lowerPrice: 10.00,
//                                            higherPrice: 25.00,
//                                            rating: 3.6
//                                        )
//                                    )
                                
                                    
                                }
                            }.padding(.vertical,30)

                            
                            
                        }//END: vstack
                        .padding(.vertical,30)
                        .frame(maxWidth:.infinity, maxHeight: .infinity)
                         .background(Color("sec"))
                             .clipShape(
                               .rect(topLeadingRadius: 60,
                                     topTrailingRadius: 60,
                                    )
                             ).background(.main)
                        .ignoresSafeArea()
                    
        
//                    }//END: Z
                    
                    
                    
                    
                    
                }//END: Vstack--Main
                
                
                
                
            }//End: Zstack -background
            
            
            
            
        }//END: Navigation
        

    }//END: body
}//END: View

#Preview {
    SpecialistView()
}
