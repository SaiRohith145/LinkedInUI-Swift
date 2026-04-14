//
//  PostCardView.swift
//  LinkedInUI
//
//  Created by Sai Rohith on 14/04/26.
//

import SwiftUI


struct SocialView {
    var ids : Int
    var image : String
    var title : String
}

var socialView: [SocialView] = [
    .init(ids: 0, image: "hand.thumbsup", title: "Like"),
    .init(ids: 1, image: "text.bubble", title: "Comment"),
    .init(ids: 2, image: "arrow.turn.up.right", title: "Share"),
    .init(ids: 3, image: "paperplane.fill", title: "Send")
]

let samplePostData = PostData(id: 1, Image: "02", title: "Sai Rohith", followers: 5, profileImage: "1")

struct PostCardView: View {
    
    var data : PostData
    
    var body: some View {
        VStack(alignment: .center, spacing: 5){
            Rectangle()
                .foregroundStyle(.gray.opacity(0.4))
                .frame(width: .infinity, height: 8)
            HStack{
                Image(data.profileImage)
                    .resizable()
                    .clipShape(Circle())
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 70, height: 70, alignment: .center)
                VStack(alignment: .leading){
                    Text(data.title)
                        .font(.system(.callout))
                        .fontWeight(.semibold)
                    Text("\(data.followers) followers")
                        .font(.system(.callout))
                        .foregroundStyle(.gray)
                    Text("8m")
                        .font(.system(.caption2))
                        .foregroundStyle(.gray)
                }
                Spacer()
                Image(systemName: "ellipsis")
                    .resizable()
                    .foregroundStyle(.gray)
                    .frame(width: 20, height: 5)
            }.padding(.horizontal)
            Text("Looking for the new skill to improve this year. This will helps me to upgrade my self.")
            Image(data.Image)
                .resizable()
                .aspectRatio(contentMode: .fit)
            Divider()
        }
    }
}

#Preview {
    PostCardView(data: samplePostData)
}
