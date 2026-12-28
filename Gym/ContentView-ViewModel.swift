import Foundation

extension ContentView{
    @Observable
    class ViewModel{
        
         var exercise=""
         var selected: MuscleGroup = .chest
         var selectedType: ExerciseType = .normal
         var series = 0
         var weight=0.0
         var reps=0
         var time=0
         var date=Date.now
         var errTitle=""
         var errMsg=""
         var showingError=false
         var canSave : Bool{
             !exercise.isEmpty
        }
        private  var displayName:String{  exercise.isEmpty ? "New exercise":"\(exercise)"}
        var summary: String{
            switch selectedType {
            case .normal:
                "\(displayName) · \(selected.rawValue) · \(series) × \(reps) @ \(weight.kg)"
            case .reps:
                "\(displayName) · \(selected.rawValue) · \(series) × \(reps)"
            case .time:
                "\(displayName) · \(selected.rawValue) · \(series) × \(time.seconds)"        }
        }
        func reset(){
            reps=0
            series=0
            time=0
            weight=0
            exercise=""
            date=Date.now
        }
        func makeExercise()->LoggedExercise?{
            guard exercise != "" else{
                wordError(title: "Error", message: "Cannot be empty value")
                return nil
            }
            guard series != 0 else{
                wordError(title: "Error", message: "You have to enter the number of series")
                return nil
            }
            switch selectedType {
            case .normal:
                guard reps != 0 else{
                    wordError(title: "Error", message: "You must enter reps number")
                    return nil
                }
                guard weight != 0 else{
                    wordError(title: "Error", message: "You must enter weight")
                    return nil
                }
            case .reps:
                guard reps != 0 else{
                    wordError(title: "Error", message: "You must enter reps number")
                    return nil
                }
            case .time:
                guard time != 0 else{
                    wordError(title: "Error", message: "You must enter time for this type of exercise")
                    return nil
                }
            }
            let singleExercise=LoggedExercise.init(title: exercise, group: selected, type: selectedType, series: series, reps: reps, weight: weight, date: date, time: time)

            reset()
            return singleExercise
        }
        func wordError(title: String, message: String) {
            errTitle = title
            errMsg = message
            showingError = true
        }
    }
}


