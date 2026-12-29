//
//  LoadingLibrary.swift
//  Gym
//
//  Created by Amil Lujinovic on 29. 12. 2026..
//

import SwiftUI

struct LoadingLibrary:View {
    var body: some View {
    
            VStack{
                ProgressView()
                Text("Loading exercises")
            }
    }
}
#Preview {
    LoadingLibrary()
}
