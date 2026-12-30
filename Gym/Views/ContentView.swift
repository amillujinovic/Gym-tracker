import SwiftUI
import SwiftData
struct ContentView: View {
    
    @State private var resetButton = false
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var modelContext
    @State private var viewModel=ViewModel()
    @State private var counter=0
    
    
    var body: some View {
        NavigationStack{
            Form{
                Section("Pick a date"){
                    DatePicker("Pick a date",selection: $viewModel.date,displayedComponents:.date)
                }
                Section{
                    NavigationLink(){
                        ExerciseLibraryView(save:{
                            name in viewModel.exercise=name
                        })
                    } label: {
                        HStack{
                            Text("Exercise:")
                            Spacer()
                            Text(viewModel.exercise.isEmpty ? "Chose":viewModel.exercise)
                        }
                    }
                }
                Section{
                    Picker("Pick a muscle group",selection: $viewModel.selected){
                        ForEach(MuscleGroup.allCases,id:\.self){
                            unit in Text(unit.rawValue)
                        }
                    }
                }
                Section("Type"){
                    Picker("Movement type",selection: $viewModel.selectedType){
                        ForEach(ExerciseType.allCases,id:\.self){
                            unit in Text(unit.rawValue)
                        }
                    }.pickerStyle(.segmented)
                }
                Section("Details"){
                    switch viewModel.selectedType {
                    case .normal:
                        Stepper("Reps: \(viewModel.reps)",value:$viewModel.reps,in: 0...30)
                        Stepper("Weight: \(viewModel.weight.kg)",value:$viewModel.weight,in:0...300,step:2.5)
                        
                    case .reps:
                        Stepper("Reps: \(viewModel.reps)",
                                value:$viewModel.reps,in: 0...30)
                    case .time:
                        Stepper("Time: \(viewModel.time.seconds)",value: $viewModel.time,in:0...600,step:15)
                    }
                }
                Section{
                    Stepper("Series: \(viewModel.series)",value: $viewModel.series,in:0...40)
                }
            }.sensoryFeedback(.success, trigger: counter)
                .gymModifier()
                .safeAreaInset(edge: .bottom){
                    SummaryBar(summary: viewModel.summary,canSave: viewModel.canSave,date:viewModel.date,onSave:save)
                }
                .navigationTitle("New training")
                .preferredColorScheme(.dark)
                .alert("Reset this exercise", isPresented: $resetButton){
                    Button("Reset",role: .destructive){ viewModel.reset()}
                    Button("Cancel",role:.cancel){}
                } message:{
                    
                    Text("Name,weight,reps and series will be reset on default values!")
                }
                .alert(viewModel.errTitle, isPresented: $viewModel.showingError){
                    Button("Cancel",role:.cancel){}
                } message: {
                    Text(viewModel.errMsg)
                }
                .toolbar{
                    Button("Reset"){
                        resetButton=true
                    }.capsulledButton(color: .gymAccent)
                    
                }
        }
    }
    func save(){
        print("save tapped")
        if let newExercise=viewModel.makeExercise(){
            print("exercise made: \(newExercise.title)")
            modelContext.insert(newExercise)
            counter+=1
            dismiss()
            
        }
        
    }
    
}
#Preview {
    ContentView().modelContainer(for:LoggedExercise.self,inMemory: true)
}

