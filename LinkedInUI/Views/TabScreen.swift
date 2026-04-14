//
//  TabScreen.swift
//  LinkedInUI
//
//  Created by Sai Rohith on 14/04/26.
//

import SwiftUI

struct TabScreen: View {
    var body: some View {
        TabView{
            Tab("Home",systemImage: "house.fill"){
                HomeScreen()
            }
            Tab("MyNetwork", systemImage: "person.2.fill"){
                MyNetworkScreen()
            }
            Tab("Post", systemImage: "plus.app.fill"){
                Text("Post")
            }
            Tab("Notifications", systemImage: "bell.badge.fill"){
                Text("Notifications")
            }
            Tab("Jobs", systemImage: "briefcase.fill"){
                Text("Jobs")
            }
            
            
        }
    }
}

#Preview {
    TabScreen()
}
