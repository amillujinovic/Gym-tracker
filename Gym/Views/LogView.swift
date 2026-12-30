import SwiftUI
import SwiftData
struct LogView: View {
    @Environment(\.modelContext) var modelContext
    @State private var show = false
    @Query(sort:\LoggedExercise.date,order: .reverse) var exercises:[LoggedExercise]
    var body: some View {
        NavigationStack {
            List {
                ForEach(exercises) { item in
                    NavigationLink{
                        ExerciseDetailView(exercise: item)
                    } label:{
                        HStack {
                            VStack(alignment: .leading) {
                                Text(item.title)
                                Text(item.group.rawValue)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            Text(item.result).foregroundStyle(item.weight>=100 ? Color.gymAccent:.primary)

                        }
                    }
                }
                .onDelete(perform: remove(at:))
            }
            .gymModifier()
            .navigationTitle("GymLog")
            .preferredColorScheme(.dark)
            .toolbar {
                ToolbarItem(placement: .topBarLeading){
                    EditButton()
                }
                ToolbarItem(placement: .topBarTrailing){
                    Button("+") {
                        show = true
                    }
                    .primaryButton()
                }
            }
            .sheet(isPresented: $show) {
                ContentView()
            }
        }
    }
    func remove(at offsets: IndexSet){
        for offset in offsets{
            let exercise=exercises[offset]
            modelContext.delete(exercise)
        }
    }
    
    
}

#Preview {
        LogView()
            .modelContainer(for: LoggedExercise.self, inMemory: true)
    }

