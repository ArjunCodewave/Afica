//
//  ExternalWeblinkView.swift
//  Afica
//
//  Created by Arjun Rana on 24/12/25.
//

import SwiftUI

struct ExternalWeblinkView: View {
    let animal : Animal
    var body: some View {
        GroupBox{
            HStack{
                Image(systemName: "globe")
                Text("Wikipedia")
                Spacer()
                Group{
                    Image(systemName: "arrow.up.right.square")
                    Link(animal.name, destination: (URL(string: animal.link) ?? URL(string:"https://wikipedia.org"))!)
                }
                .foregroundStyle(.accent)
                
            }//: HStck
        }
    }
}


#Preview(traits: .sizeThatFitsLayout) {
    let animals: [Animal] =  Bundle.main.decode("animals.json")
    ExternalWeblinkView(animal: animals[0])
        .padding()
    
}
