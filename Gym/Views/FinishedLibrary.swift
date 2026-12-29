//
//  FinishedLibrary.swift
//  Gym
//
//  Created by Amil Lujinovic on 29. 12. 2026..
//

import SwiftUI
struct FinishedLibrary:View {
    let exercises:[String]
    let onSelect:(String)->Void
    var body: some View {
        List{
            ForEach(exercises,id:\.self){ exercise in
                Button{onSelect(exercise)}label: {
                    HStack{
                        Image(systemName: "dumbbell").frame(width: 52,height: 52).background(.gray.opacity(0.3)).clipShape(.circle)
                        Text("\(exercise)")
                        
                    }
                }
            }
        }
    }
}
#Preview {
    FinishedLibrary(
        exercises: ["Squat", "Bench Press", "Deadlift", "Pull-ups"],
        onSelect: { exercise in
            print("Selected: \(exercise)")
        }
    )
    .preferredColorScheme(.dark)
}
