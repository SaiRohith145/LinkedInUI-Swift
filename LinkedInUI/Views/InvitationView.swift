//
//  InvitationView.swift
//  LinkedInUI
//
//  Created by Sai Rohith on 13/04/26.
//

import SwiftUI

let sampleData = NetworkModel(id: 1, name: "Rahul Sodana", position: "SDE at Amazon", mutual: 12, image: "01")

struct InvitationView: View {
    var Data : NetworkModel;
    var body: some View {
        HStack(spacing: 5){
            Image(Data.image)
                .resizable()
                .clipShape(.circle)
                .aspectRatio(contentMode: .fit)
                .frame(width: 80, height: 80)
            VStack(alignment: .leading){
                Text(Data.name)
                    .font(.system(.callout))
                    .fontWeight(.medium)
                Text(Data.position)
                    .font(.system(.subheadline))
                    .foregroundStyle(.gray)
                    .fontWeight(.semibold)
                Text("\(Data.mutual) mutual connections")
                    .font(.system(.caption))
                    .foregroundStyle(.gray)
            }
            Spacer()
            HStack(spacing: 15){
                Image(systemName: "multiply.circle")
                    .resizable()
                    .frame(width: 30, height: 30)
                    .foregroundStyle(.gray.opacity(0.7))
                Image(systemName: "checkmark.circle")
                    .resizable()
                    .frame(width: 30, height: 30)
                    .foregroundStyle(.blue.opacity(0.7))
            }.padding(.trailing)
            
        }.padding(.all, 5)
    }
    
}

#Preview {
    InvitationView(Data: sampleData)
}
