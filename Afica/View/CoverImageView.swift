//
//  CoverImageView.swift
//  Afica
//
//  Created by Arjun Rana on 18/12/25.
//

import SwiftUI

struct CoverImageView: View {
    //MARK: - properties
    let coverImage: [CoverImage] =
    Bundle.main.decode("covers.json")
    //MARK: - BODY
    var body: some View {
        TabView{
            ForEach(coverImage) { item in
                Image(item.name)
                    .resizable()
                    .scaledToFill()
                   .frame(width: 400, height: 200)
                    
            }//: LOOP  for
        }//: TAb
        .tabViewStyle(PageTabViewStyle())
        //.frame(height: 300)
    }
}

//MARK: - PREVIEW

#Preview(traits: .fixedLayout(width: 400, height: 300)) {
    CoverImageView()
        
}
