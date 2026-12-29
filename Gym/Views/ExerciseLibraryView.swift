//
//  ExerciseLibraryView.swift
//  Gym
//
//  Created by Amil Lujinovic on 29. 12. 2026..
//
import SwiftUI
enum States{
    case loading
    case finished
    case error
}
struct ExerciseLibraryView:View {
    @State private var defaultView=States.loading
    @State private var serverExercises=[String]()
    var body: some View {
        Group{
            switch defaultView {
            case .loading:
                LoadingLibrary()
            case .finished:
            FinishedLibrary(exercises: serverExercises, onSelect: { exercise in print("Selected: \(exercise)")})
            case .error:
                ErrorLibrary(load:{
                    defaultView = .loading
                    Task{
                        await load()
                    }
                })
            }
        }.navigationTitle("Library").gymModifier().preferredColorScheme(.dark).task {
            await load()
        }
    }
    func load() async{
        guard let url = URL(string:"https://wger.de/api/v2/exerciseinfo/?language=2&limit=20&format=json") else{
            defaultView = .error
            return
        }
        do{
            let (data,_)=try await URLSession.shared.data(from:url)
            print(String(data: data, encoding: .utf8) ?? "nema teksta")
            defaultView = .finished
            
        }catch{
            print("Load failed: \(error)")
            defaultView = .error
        }
        
    }
}
#Preview {
    NavigationStack {
        ExerciseLibraryView()
    }
}
