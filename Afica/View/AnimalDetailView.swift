//
//  AnimalDetailView.swift
//  Afica
//
//  Created by Arjun Rana on 21/12/25.
//

import SwiftUI

struct AnimalDetailView: View {
    //MARK: - PROPERTIES
    
    let animal : Animal
    
    //MARK: - BODY
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false){
            VStack(alignment: .center, spacing: 20){
                // HERO image
                Image(animal.image).resizable()
                    .scaledToFit()
                // TITLE
                Text(animal.name.uppercased())
                    .font(.largeTitle)
                    .fontWeight(.heavy)
                    .multilineTextAlignment(.center)
                    .padding(.vertical, 8)
                    .foregroundColor(.primary)
                    .background(
                        Color.accentColor.frame(height: 6)
                            .offset(y: 23)
                    )
                // HEADLINE
                Text(animal.headline)
                    .font(.headline)
                    .multilineTextAlignment(.leading)
                    .foregroundColor(.accentColor)
                    .padding(.horizontal)
                // GALLERY
                Group{
                    HeadingView(headingImage: "photo.on.rectangle.angled", headingText: "Wildness in Picture")
                    InsetGalleryView(animal: animal)
                }
                // FACTS
                Group{
                    HeadingView(headingImage: "questionmark.circle", headingText: "Did you know?")
                    InsetFactView(animal: animal)
                }
                    .padding(.horizontal)
                
                // DESCRIPTION
                Group{
                    HeadingView(headingImage:
                                    "info.circle", headingText: "All about \(animal.name)")
                    Text(animal.description)
                        .multilineTextAlignment(.leading)
                }
                //MAP
                Group{
                    HeadingView(headingImage: "map", headingText: "National Park")
                    InsetMapView()
                }
                
                //LINK
                Group{
                    HeadingView(headingImage: "books.vertical", headingText: "Learn More")
                    ExternalWeblinkView(animal: animal)
                }
            }
            .navigationBarTitle("Learn about\(animal.name)",displayMode: .inline)
        }
        }//: SCROLL
    }

// MARK: - PREVIEW
struct AnimalDetailView_Previews: PreviewProvider {
    static let animals : [Animal] = Bundle.main.decode("animals.json")
    static var previews: some View{
        NavigationView{
            AnimalDetailView(animal: animals[0])
        }
        .previewDevice("iphone 11 pro")
    }
}
