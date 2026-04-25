//
//  StepsView.swift
//  104-project-ch8
//
//  Created by Kit Sitou on 4/18/26.
//

import SwiftUI

struct StepsView: View {
    var body: some View {
        VStack(spacing:60){
            //MARK: -Ttile--
            VStack(spacing: 14){
                Text("Goal Achieved!")
                    .foregroundStyle(Color("Accent"))
                    .brightness(-0.2)
//                    .font(.system(size:36, weight: .bold))
                    .font(.largeTitle .bold())
                Text("Share with Friends")
                    .font(.title3)
            }
            
            
            //MARK: --Card--
            VStack(spacing: 14){
                HStack{
                    Image(systemName:"person")
                        .resizable()
                        .scaledToFit()
                        .frame(width:30, height:30)
                        .clipShape(Circle())
                    Text("Fernanda Murillo")
                        .font(.headline)
                    Spacer()
                    Image(systemName: "waveform.path.ecg")
                        .font(.headline)
                        .foregroundStyle(Color("Accent"))
//                        .foregroundStyle(Color.blue)
                }.padding()
                
                ZStack{
                    Circle()
                        .stroke(lineWidth: 12)
                        .foregroundStyle(Color("Accent"))
                        .frame(width: 160)
                    
                    VStack{
                        Image(systemName: "figure.walk")
                            .font(.largeTitle)
                            .foregroundStyle(.gray)
                        Text("8,000")
                            .font(.title2.bold())
                        
                        Text("Steps Today")
                            .font(.subheadline)
                            .foregroundStyle(.gray)
                        
                    }
                        
                }
                
                
                HStack{
                    VStack{
                        Text("300").font(.subheadline.bold())
                        Text("Calories").font(.subheadline.bold())
                            .foregroundStyle(.gray)
                    }
                    Spacer()
                    VStack{
                        Text("8,000").font(.subheadline.bold())
                        Text("Daily Goal").font(.subheadline.bold())
                            .foregroundStyle(.gray)
                    }
                }.padding()
            }
            .background(.white)
            .cornerRadius(12)
            .shadow(color: .gray.opacity(0.3),radius: 6, x:0, y:5)
            .padding(.horizontal, 32)
            
            //MARK: --Bottons--
            VStack(spacing: 14){
                Text("Share your achievement with the #workforlife")
                    .font(.subheadline.bold())
                
                Button(action:{}){
                    Text("Share with Friends")
                        .foregroundStyle(.white)
                        .font(.subheadline.bold())
                        .padding()
                        .background(.accent)
                        .cornerRadius(50)
                }
                Text("Not Now")
                    .foregroundStyle(.accent)

            }
            
            
            
        }//MainVstack
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color("Background"))

    }//END: bodyView
}//END: stepsView

#Preview {
    StepsView()
}
