//
//  ContentView.swift
//  Gym
//
//  Created by Amil Lujinovic on 21. 12. 2026..
//

import SwiftUI
extension Color
{
    static let gymAccent=Color(red: 0xC8 / 255, green: 0xF0 / 255, blue: 0x4A / 255)
    static let gymBackgroundTop = Color(red: 0x1A / 255, green: 0x1F / 255, blue: 0x27 / 255)
    static let gymBackgroundBottom = Color(red: 0x0E / 255, green: 0x10 / 255, blue: 0x14 / 255)
}
struct CustomModifier: ViewModifier{
    @Environment(\.isEnabled) private var isEnabled
    func body(content: Content) -> some View {
        content
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .tint(.gymAccent)
            .foregroundStyle(isEnabled ?  Color.black : Color.secondary)
    }
}
struct ButtonModifier: ViewModifier {
    var color:Color
    func body(content: Content) -> some View {
        
        content
            .padding(.horizontal,14)
            .padding(.vertical,6)
            .background(color)
            .clipShape(.capsule)
            .foregroundStyle(.black)
    }
}


struct GymModifier: ViewModifier{
    func body(content: Content) -> some View {
        content
            .background(LinearGradient(colors: [.gymBackgroundTop,.gymBackgroundBottom], startPoint: .top, endPoint: .bottom).ignoresSafeArea())
            .scrollContentBackground(.hidden)
    }
}
extension View{
    func primaryButton()->some View{
        modifier(CustomModifier())
    }
    func gymModifier()-> some View{
        modifier(GymModifier())
    }
    func capsulledButton(color:Color)->some View{
        modifier(ButtonModifier(color:color))
    }
}
struct SummaryBar:View {
    let summary:String
    var canSave:Bool
    var date:Date
    var body: some View {
        VStack{
            Text("Summary").font(.caption).foregroundStyle(.secondary).textCase(.uppercase)
            Text(summary).fontWeight(.semibold).foregroundStyle(canSave ? .primary:.secondary)
            Text("Date: \(date.formatted(date: .numeric,time:.omitted))")
            Button{}label: {
                Text("Save").fontWeight(.bold).frame(maxWidth:.infinity)
            }.primaryButton().disabled(!canSave)
        }.frame(maxWidth: .infinity)
            .padding().background(.thinMaterial)
    }
}
extension Double{
    var kg:String{
        return self.formatted()+" kg"
    }
}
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
    enum MuscleGroup:String,CaseIterable{
        case chest
        case back
        case legs
        case shoulders
        case arms
        case core
    }
    enum ExerciseType:String,CaseIterable{
        case normal
        case reps
        case time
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






#Preview {
    ContentView()
}
