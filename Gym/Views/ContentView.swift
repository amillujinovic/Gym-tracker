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
    @State private var exercises=[LoggedExercise]()
    @State private var errTitle=""
    @State private var errMsg=""
    @State private var showingError=false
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
            "\(displayName) · \(selected.rawValue) · \(series) × \(time.seconds)"        }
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
                        Stepper("Time: \(time.seconds)",value: $time,in:0...600,step:15)
                    }
                }
                Section{
                    Stepper("Series: \(series)",value: $series,in:0...40)
                }
                Section("Today"){
                    ForEach(exercises){
                        item in HStack{
                            VStack(alignment: .leading){
                                Text(item.title).fontWeight(.bold)
                                Text(item.group.rawValue).fontWeight(.regular)
                            }
                            Spacer()
                            Text(item.result)
                        }
                    }
                    
                }
            }.gymModifier()
            
            
                .safeAreaInset(edge: .bottom){
                    SummaryBar(summary: summary,canSave: !exercise.isEmpty,date:date,onSave:onSave)
                }
            
            
            
            
                .navigationTitle("New training")
                .preferredColorScheme(.dark)
                .alert("Reset this exercise", isPresented: $resetButton){
                    Button("Reset",role: .destructive){ reset()}
                    Button("Cancel",role:.cancel){}
                } message:{
                    
                    Text("Name,weight,reps and series will be reset on default values!")
                }
                .alert(errTitle, isPresented: $showingError){
                    Button("Cancel",role:.cancel){}
                } message: {
                    Text(errMsg)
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
    func onSave(){
        guard exercise != "" else{
            return wordError(title: "Error", message: "Cannot be empty value")
        }
        guard series != 0 else{
            return wordError(title: "Error", message: "You have to enter the number of series")
        }
        switch selectedType {
        case .normal:
            guard reps != 0 else{
                return wordError(title: "Error", message: "You must enter reps number")
            }
            guard weight != 0 else{
                return wordError(title: "Error", message: "You must enter weight")
            }
        case .reps:
            guard reps != 0 else{
                return wordError(title: "Error", message: "You must enter reps number")
            }
        case .time:
            guard time != 0 else{
                return wordError(title: "Error", message: "You must enter time for this type of exercise")
            }
        }
        let singleExercise=LoggedExercise.init(title: exercise, group: selected, type: selectedType, series: series, reps: reps, weight: weight, date: date, time: time)
        
        withAnimation{
            exercises.insert(singleExercise, at: 0)}
        reset()
    }
    func wordError(title: String, message: String) {
        errTitle = title
        errMsg = message
        showingError = true
    }

}
#Preview {
    ContentView()
}

