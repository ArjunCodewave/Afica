//
//  ContentView.swift
//  Afica
//
//  Created by Arjun Rana on 18/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        
        let animals: [Animal] = Bundle.main.decode("animals.json")
        
        
        
        NavigationView {
            List {
                CoverImageView()
                    .frame(height: 300)
                    .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                ForEach(animals) {animal in
                    NavigationLink( destination: AnimalDetailView(animal: animal)){
                        AnimalListItemView(animal: animal)
                    }//: LINK
                   
                }
            }
            .navigationBarTitle("Africa", displayMode: .large)
            }
        }
    }


#Preview {
    ContentView()
}
