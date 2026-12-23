import SwiftUI
extension Double{
    var kg:String{
        return self.formatted()+" kg"
    }
}
extension Int{
    var seconds:String{
        return Duration.seconds(self).formatted(.time(pattern: .minuteSecond))
    }
}
