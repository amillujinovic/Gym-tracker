import SwiftUI
struct SummaryBar:View {
    
    let summary:String
    var canSave:Bool
    var date:Date
    let onSave:()->Void
    
    var body: some View {
        VStack{
            Text("Summary").font(.caption).foregroundStyle(.secondary).textCase(.uppercase)
            Text(summary).fontWeight(.semibold).foregroundStyle(canSave ? .primary:.secondary)
            Text("Date: \(date.formatted(date: .numeric,time:.omitted))")
            Button{onSave()
            
            }label: {
                Text("Save").fontWeight(.bold).frame(maxWidth:.infinity)
                
            }.primaryButton().disabled(!canSave)
        }.frame(maxWidth: .infinity)
            .padding().background(.thinMaterial)
    }
}

#Preview {
    SummaryBar(
        summary: "Squat · 5 × 5 @ 100 kg",
        canSave: true,
        date: .now,
        onSave: {}
    )
    .preferredColorScheme(.dark)
}
