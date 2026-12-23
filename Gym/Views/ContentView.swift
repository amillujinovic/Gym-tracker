import SwiftUI
struct ContentView: View {
    @State private var exercise=""
    @State private var selected: MuscleGroup = .chest
    @State private var selectedType: ExerciseType = .normal
    @State private var series = 0
    @State private var weight=0.0
    @State private var reps=0
    @State private var time=0
    @State private var resetButton = false
    @State private var date=Date.now
    private  var displayName:String{  exercise.isEmpty ? "New exercise":"\(exercise)"}
    private var timeText:String{
        Duration.seconds(time).formatted(.time(pattern: .minuteSecond))
    }
    
    
    var summary: String{
        switch selectedType {
        case .normal:
            "\(displayName) · \(selected.rawValue) · \(series) × \(reps) @ \(weight.kg)"
        case .reps:
            "\(displayName) · \(selected.rawValue) · \(series) × \(reps)"
        case .time:
            "\(displayName) · \(selected.rawValue) · \(series) × \(timeText)"        }
    }
    
    var body: some View {
        NavigationStack{
            Form{
                Section("Pick a date"){
                    DatePicker("Pick a date",selection: $date,displayedComponents:.date)
                }
                Section{
                    TextField("Exercise",text: $exercise)}
                Section{
                    Picker("Pick a muscle group",selection: $selected){
                        ForEach(MuscleGroup.allCases,id:\.self){
                            unit in Text(unit.rawValue)
                        }
                    }
                }
                Section("Type"){
                    Picker("Movement type",selection: $selectedType){
                        ForEach(ExerciseType.allCases,id:\.self){
                            unit in Text(unit.rawValue)
                        }
                    }.pickerStyle(.segmented)
                }
                Section("Details"){
                    switch selectedType {
                    case .normal:
                        Stepper("Reps: \(reps)",value:$reps,in: 0...30)
                        Stepper("Weight: \(weight.kg)",value:$weight,in:0...300,step:2.5)
                        
                    case .reps:
                        Stepper("Reps: \(reps)",
                                value:$reps,in: 0...30)
                    case .time:
                        Stepper("Time: \(timeText)",value: $time,in:0...600,step:15)
                    }
                }
                Section{
                    Stepper("Series: \(series)",value: $series,in:0...40)
                }
                
            }.gymModifier()
            
            
                .safeAreaInset(edge: .bottom){
                    SummaryBar(summary: summary,canSave: !exercise.isEmpty,date:date)
                }
            
            
            
            
                .navigationTitle("New training")
                .preferredColorScheme(.dark)
                .alert("Reset this exercise", isPresented: $resetButton){
                    Button("Reset",role: .destructive){ reset()}
                    Button("Cancel",role:.cancel){}
                } message:{
                    
                    Text("Name,weight,reps and series will be reset on default values!")
                }
            
                .toolbar{
                    Button("Reset"){
                        resetButton=true
                        
                        
                    }.capsulledButton(color: .gymAccent)
                    
                }
        }
    }
    func reset(){
        reps=0
        series=0
        time=0
        weight=0
        exercise=""
        date=Date.now
    }
    
}
