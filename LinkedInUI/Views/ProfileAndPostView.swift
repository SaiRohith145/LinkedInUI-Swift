//
//  ProfileAndPostView.swift
//  LinkedInUI
//
//  Created by Sai Rohith on 14/04/26.
//

import SwiftUI

struct ProfileAndPostView: View {
    var body: some View {
        VStack(alignment: .leading){
            SearchBar()
            Divider()
            HStack{
                Image(systemName: "square.and.pencil")
                Text("Share a Post")
            }.padding(.horizontal)
            Divider()
            HStack{
                Image(systemName: "photo")
                    .foregroundStyle(.blue)
                Text("photo")
                Spacer()
                Image(systemName: "video")
                    .foregroundStyle(.green)
                Text("photo")
                Spacer()
                Image(systemName: "calendar")
                    .foregroundStyle(.orange)
                Text("photo")
            }.padding(.horizontal)
            
        }
    }
}

#Preview {
    ProfileAndPostView()
}
