//
//  HeadingView.swift
//  Afica
//
//  Created by Arjun Rana on 22/12/25.
//

import SwiftUI

struct HeadingView: View {
    //MARK: - Pro..
    var headingImage: String
    var headingText: String
    //MARK: - BODY
    var body: some View {
        HStack{
            Image(systemName: headingImage)
                .foregroundColor(.accentColor)
                .imageScale(.large)
            
           Text(headingText)
                .font(.title3)
                .fontWeight(.bold)
                .fontDesign(.serif)
        }
        .padding(.vertical)
    }
}

struct HeadingView_Previews: PreviewProvider{
    static var previews: some View{
        HeadingView(headingImage: "photo.on.rectangle.angled", headingText: "Wildness in Pictures")
            .previewLayout(.sizeThatFits)
            .padding()
    }
}
