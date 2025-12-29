//
//  InsetGalleryView.swift
//  Afica
//
//  Created by Arjun Rana on 22/12/25.
//

import SwiftUI

struct InsetGalleryView: View {
    
    
    
    let animal : Animal
    var body: some View {
        ScrollView(.horizontal , showsIndicators: false ){
            
            HStack(alignment: .center, spacing: 15){
                ForEach(animal.gallery, id: \.self) { item in
                    Image(item).resizable().scaledToFit().frame(height: 200).cornerRadius(15)
                }
            }//: Hstack
        }
    }
}
let animals: [Animal] =  Bundle.main.decode("animals.json")
#Preview(traits: .sizeThatFitsLayout) {
    InsetGalleryView(animal: animals[0])
        .padding()
    
}

