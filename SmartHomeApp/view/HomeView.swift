//
//  HomeView.swift
//  SmartHomeApp
//
//  Created by Malek  Zarrouki on 23/11/2026.
//


import SwiftUI

struct HomeView: View {

    var body: some View {
        List {
            RoomView(room: .kitchen)
            RoomView(room: .livingRoom)
            RoomView(room: .bathroom)
            RoomView(room: .bedroom)
        }
    }
}

#Preview {
    HomeView()
}
