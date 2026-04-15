import UIKit
enum AppColor {
    case main
    case defaultWhite
    case description
    
    var uiColor: UIColor {
        switch self {
        case .main: return UIColor.mainWhite
        case .defaultWhite: return UIColor.defaultWhite
        case .description: return UIColor.lightBlue
        }
    }
}
