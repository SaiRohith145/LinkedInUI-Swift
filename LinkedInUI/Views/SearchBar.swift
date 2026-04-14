//
//  SearchBar.swift
//  LinkedInUI
//
//  Created by Sai Rohith on 13/04/26.
//

import SwiftUI

struct SearchBar: View {
    var body: some View {
        HStack(alignment: .center,spacing:10){
            Image("demo")
                .resizable()
                .clipShape(.circle)
                .frame(width: 50, height: 50)
                .ignoresSafeArea(.all)
                .aspectRatio(contentMode: .fit)
            RoundedRectangle(cornerRadius: 8)
                .frame(width: .infinity, height: 40)
                .foregroundStyle(.blue.opacity(0.2))
                .overlay(HStack{
                    Image(systemName: "magnifyingglass")
                    Text("Search")
                        .font(.system(size: 20))
                        .foregroundStyle(.gray)
                    Spacer()
                }.padding()
                )
            Image(systemName: "ellipses.bubble.fill")
                .resizable()
                .frame(width: 30, height: 30)
                .foregroundStyle(.gray)
                .padding([.trailing],5)
            
        }.padding()
    }
}

#Preview {
    SearchBar()
}
