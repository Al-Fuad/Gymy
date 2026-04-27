//
//  OnboardingView.swift
//  Gymy
//
//  Created by Nur on 27/4/26.
//

import SwiftUI

struct OnboardingView: View {
    @State private var selectPage = 0
    @State var pageArr = [
        [
            "title": "Exercises",
                 "subtitle": "To Your Personalized Profile",
                 "image": "in_1"
        ],
        
        ["title": "Keep Eye On Health\nTracking",
         "subtitle": "Log & reminder your activities",
         "image": "in_2"],
        
        ["title": "Check Your Progress",
         "subtitle": "An tracking calendar",
         "image": "in_3"],
    ]
    
    var body: some View {
        ZStack(alignment: .center){
            TabView(
                selection: $selectPage.animation() ){
                    ForEach(0 ..< pageArr.count, id: \.self){
                        index in
                        let iObj = pageArr[index]
                        
                        VStack{
                            Text(iObj["title"] ?? "")
                                .multilineTextAlignment(.center)
                                .font(.customfont(.bold, fontSize: 24))
                            Text(iObj["subtitle"] ?? "")
                                .multilineTextAlignment(.center)
                                .font(.customfont(.semiBold, fontSize: 14))
                            Image(iObj["image"] ?? "")
                                .resizable()
                                .scaledToFit()
                                .frame(width: .widthPer(per: 0.65))
                        }
                    }
                }
        .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                .overlay( HStack(spacing: 8) {
                        
                    ForEach( 0 ..< pageArr.count, id: \.self) {
                        index in
                        
                        Capsule()
                            .fill(selectPage == index ? Color.primaryApp  : Color.inActive )
                            .frame(width: 8, height: 8)
                    }
                    
                }.padding(.bottom, .heightPer(per: 0.2)) , alignment: .bottom)
                
            VStack {
                HStack{
                    Spacer()
                    Button(action:{}, label: {
                        Text("Skip")
                            .font(.customfont(.light, fontSize: 12))
                            .horizontal15
                            .vertical8
                    })
                    .foregroundColor(.secondaryText)
                    .background(Color.txtBG)
                    .overlay(
                        RoundedRectangle(cornerRadius: 25)
                            .stroke(Color.board, lineWidth: 1)
                    )}
                Spacer()
                Button(action:{}, label: {
                    Text("Next")
                        .font(.customfont(.semiBold, fontSize: 14))
                        .horizontal15
                })
                .foregroundColor(.btnPrimaryText)
                .frame(width: 150,height: 50)
                .background(Color.primaryApp)
                .cornerRadius(25)
            }
            .horizontal20
            .topWithSafe
            .bottomWithSafe
        }.navHide
    }
}

#Preview {
    OnboardingView()
}
