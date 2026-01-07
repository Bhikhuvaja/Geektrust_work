
import UIKit
import SVProgressHUD
class ProgressHUD {


    class func show() {
        SVProgressHUD.setBackgroundColor(UIColor.gray)
        SVProgressHUD.show()

    }

    class func hide() {
        SVProgressHUD.dismiss()

    }

    private class func removeSpinner() {
        SVProgressHUD.dismiss()

    }
}
