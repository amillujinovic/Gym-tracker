import SwiftUI
struct ExerciseDetailView:View{
    @Binding var exercise:LoggedExercise
    var body: some View {
        Form{
                Section("Podaci"){
                        HStack{
                            Text("Misicna grupa")
                            Spacer()
                            Text("\(exercise.group)")
                        }
                        
                        HStack{
                            Text("Tip")
                            Spacer()
                            Text("\(exercise.type)")
                        }
                        
                        
                        HStack{
                            Text("Rezultat")
                            Spacer()
                            Text("\(exercise.result)").foregroundStyle(.green)
                        }
                    }
            Section{
                Stepper("Serije:\(exercise.series)",value:$exercise.series,in: 0...100)
                Stepper("Ponavljanja: \(exercise.reps)",value:$exercise.reps,in:0...50)
                Stepper("Tezina: \(exercise.weight.formatted())",value:$exercise.weight,in:0...250)
            }header: {
                Text("Uredi")
            }
            
            footer:{
                Text("Nema dugmeta Sačuvaj: promjena odmah važi i u listi, a lista je odmah snima u UserDefaults.")
            }
                                    
        }
        .navigationTitle(exercise.title).font(.title).gymModifier()
                .preferredColorScheme(.dark)
                

            }
        }

#Preview {
    
    @Previewable @State var exercise = LoggedExercise(
           title: "Squat", group: .legs, type: .normal,
           series: 5, reps: 5, weight: 100, date: .now, time: 0
       )
       ExerciseDetailView(exercise: $exercise)
}
