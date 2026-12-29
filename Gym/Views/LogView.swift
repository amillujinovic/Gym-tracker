import SwiftUI

struct LogView: View {
    @State private var exercises = Exercises()
    @State private var show = false
    
    var body: some View {
        NavigationStack {
            List {
                ForEach($exercises.exercisesArray) { $item in
                    NavigationLink{
                        ExerciseDetailView(exercise: $item)
                    } label:{
                        HStack {
                            VStack(alignment: .leading) {
                                Text(item.title)
                                Text(item.group.rawValue)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            Text(item.result)
                        }
                        
                    }
                }
                .onDelete(perform: remove(at:))
            }
            .gymModifier()
            .navigationTitle("GymLog")
            .preferredColorScheme(.dark)
            .toolbar {
                Button("+") {
                    show = true
                }
                .primaryButton()
            }
            .sheet(isPresented: $show) {
                ContentView(exercises: exercises)
            }
        }
    }
    func remove(at offsets: IndexSet){
        exercises.exercisesArray.remove(atOffsets: offsets)
    }
    
    
}

#Preview {
    LogView()
}
