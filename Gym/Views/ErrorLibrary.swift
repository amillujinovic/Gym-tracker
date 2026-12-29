//
//  ErrorLibrary.swift
//  Gym
//
//  Created by Amil Lujinovic on 29. 12. 2026..
//
import SwiftUI
struct ErrorLibrary:View {
    let load:()->Void
    var body: some View {
        VStack{
            Image(systemName: "wifi.slash").font(.system(size: 44)).foregroundStyle(.secondary)
            Text("Loading failed").font(.title)
            Text("Check internet connection and try again").font(.caption)
            Button("Try again"){
                load()
            }.buttonStyle(.borderedProminent)
        }
    }
}
#Preview {
    ErrorLibrary(load:{})
}
