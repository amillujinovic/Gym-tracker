import SwiftUI
import SwiftData
struct ExerciseDetailView:View{
    @Bindable var exercise:LoggedExercise
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss
    @State private var showAlert=false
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
                                    
        }.alert("Are you sure",isPresented: $showAlert){
            Button("Delete",role:.destructive,action: deleteExercise)
            Button("Cancel",role:.cancel){
                
            }
        
        }.toolbar{
            Button("You will delete",systemImage: "trash"){
                showAlert=true
            }
        }
        .navigationTitle(exercise.title).font(.title).gymModifier()
                .preferredColorScheme(.dark)
                

            }
    func deleteExercise(){
        modelContext.delete(exercise)
        dismiss()
    }
        }

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try! ModelContainer(for: LoggedExercise.self, configurations: config)
        let example = LoggedExercise(title: "Bench", group: .chest, type: .normal,
                                     series: 3, reps: 8, weight: 60, date: .now, time: 0)
        return NavigationStack {
            ExerciseDetailView(exercise: example).modelContainer(container)
        }

}
