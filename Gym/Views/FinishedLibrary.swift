//
//  FinishedLibrary.swift
//  Gym
//
//  Created by Amil Lujinovic on 29. 12. 2026..
//

import SwiftUI
struct FinishedLibrary:View {
    let exercises:[ExerciseElement]
    let onSelect:(String)->Void
    var body: some View {
        List{
            ForEach(exercises){ exercise in
                Button{onSelect(exercise.englishName)}label: {
                    HStack{
                        AsyncImage(url: exercise.imageURL) { image in
                            image.resizable().scaledToFill()
                        } placeholder: {
                            Image(systemName: "dumbbell")
                        }
                        .frame(width: 52, height: 52)
                        .background(.gray.opacity(0.3))
                        .clipShape(.rect(cornerRadius: 10))
                        VStack(alignment: .leading){
                            Text("\(exercise.englishName)")
                            Text("\(exercise.category.name)")
                        }
                        
                    }
                }
            }
        }
    }
}
#Preview {
    FinishedLibrary(
        exercises: [
            ExerciseElement(
                id: 73,
                category: Category(name: "Chest"),
                images: [ImageStruct(image: "https://wger.de/media/exercise-images/192/Bench-press-1.png")],
                translations: [
                    Translate(name: "Bankdrücken LH", language: 1),
                    Translate(name: "Bench Press", language: 2)
                ]
            ),
            ExerciseElement(
                id: 48,
                category: Category(name: "Arms"),
                images: [],                                          // bez slike → placeholder
                translations: [Translate(name: "Barbell Reverse Wrist Curl", language: 2)]
            )
        ],
        onSelect: { exercise in
            print("Selected: \(exercise)")
        }
    )
    .preferredColorScheme(.dark)
}
