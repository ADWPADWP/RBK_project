import UIKit

enum AppTextStyle {
    case SFMedium32
}
extension AppTextStyle {
    
    var font: UIFont {
        switch self {
        case .SFMedium32:
            return UIFont(name: "SFProDisplay-Medium", size: 32) ?? UIFont.systemFont(ofSize: 320)
        }
    }
    func attributed(_ text: String, color: AppColor) -> NSAttributedString {
        let paragraph = NSMutableParagraphStyle()
        
        return NSAttributedString(
            string: text,
            attributes: [
                .font: font,
                .foregroundColor: color.uiColor,
                .paragraphStyle: paragraph
            ]
        )
    }
}
