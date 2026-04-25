//
//  CategoryCard.swift
//  104-project-ch8
//
//  Created by Kit Sitou on 4/23/26.
//

import SwiftUI

struct CategoryCard: View {
    let icon:String
    let title:String
    var body: some View {
        VStack{
            Image(systemName: icon)
                .resizable()
                .scaledToFit()
                .frame(width:20, height:20)
                .padding()
                .background(Color("main"))
                .clipShape(.circle)
                .foregroundStyle(Color("sec"))
            
            
            Text(title)
                .font(.headline)
            
        }
        .padding()
        .frame(width:100, height:100)
        .background(.white)
        .cornerRadius(8)

        

    }

}

#Preview {
    CategoryCard(icon:"eye", title:"eyelash")
}
