//
//  InsetFactView.swift
//  Afica
//
//  Created by Arjun Rana on 22/12/25.
//

import SwiftUI

struct InsetFactView: View {
    // MARK: - PROPERTY
    let animal : Animal
    
    var body: some View {
        GroupBox {
            TabView{
                ForEach(animal.fact, id:\.self){ item in
                    Text(item).bold().italic()
                        
                }
            }
            .tabViewStyle(PageTabViewStyle())
            .frame(minHeight: 148, idealHeight: 168,maxHeight: 180)

        }//: BOX
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    let animals: [Animal] = Bundle.main.decode("animals.json")
    return InsetFactView(animal: animals[0])
        .padding()
}
