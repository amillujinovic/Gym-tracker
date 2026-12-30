import SwiftData
import SwiftUI

@main
struct GymApp: App {
    var body: some Scene {
        WindowGroup {
            LogView()
                .modelContainer(for:LoggedExercise.self)
                
        }
    }
}

