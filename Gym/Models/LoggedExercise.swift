import Foundation
struct LoggedExercise: Identifiable,Codable{
    var title:String
    var group:MuscleGroup
    var type:ExerciseType
    var series:Int
    var reps:Int
    var weight: Double
    var date:Date
    var time:Int
    var id=UUID()
    var result: String{
    switch  type {
        case .normal:
            " \(series) × \(reps) @ \(weight.kg)"
        case .reps:
            " \(series) × \(reps)"
        case .time:
            " \(series) × \(time.seconds)"        }
    }
    }

