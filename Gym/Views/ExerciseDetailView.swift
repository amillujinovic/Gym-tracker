import SwiftUI
struct ExerciseDetailView:View{
    @Binding var exercise:LoggedExercise
    var body: some View {
        Form{
                Section("Data"){
                        HStack{
                            Text("Muscle group")
                            Spacer()
                            Text("\(exercise.group)")
                        }
                        
                        HStack{
                            Text("Type")
                            Spacer()
                            Text("\(exercise.type)")
                        }
                        
                        
                        HStack{
                            Text("Result")
                            Spacer()
                            Text("\(exercise.result)").foregroundStyle(.green)
                        }
                    }
            Section{
                Stepper("Series:\(exercise.series)",value:$exercise.series,in: 0...100)
                Stepper("Reps: \(exercise.reps)",value:$exercise.reps,in:0...50)
                Stepper("Weight: \(exercise.weight.formatted())",value:$exercise.weight,in:0...250)
            }header: {
                Text("Edit")
            }
            
            footer:{
                Text("No save button: changes apply to list automaticaly.")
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
