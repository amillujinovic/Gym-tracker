import SwiftUI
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



