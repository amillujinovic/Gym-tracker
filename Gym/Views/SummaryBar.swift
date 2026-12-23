import SwiftUI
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
