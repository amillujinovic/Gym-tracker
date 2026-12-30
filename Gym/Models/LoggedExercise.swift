import Foundation
import SwiftData
@Model
class LoggedExercise{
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
    init(title: String, group: MuscleGroup, type: ExerciseType, series: Int, reps: Int, weight: Double, date: Date, time: Int, id: UUID = UUID()) {
        self.title = title
        self.group = group
        self.type = type
        self.series = series
        self.reps = reps
        self.weight = weight
        self.date = date
        self.time = time
        self.id = id
    }
    }

