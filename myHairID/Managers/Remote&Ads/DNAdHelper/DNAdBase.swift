//
//  DNAdBase.swift
//  myHairID
//
//  Created by Nguyễn Trung Kiên on 13/8/25.
//

import Foundation
import Foundation
import IronSource
import JGProgressHUD

class DNAdBase: NSObject {
    var _complete: (() -> Void)?
    var _controller: UIViewController!
    
    func showAd(_ controller: UIViewController, complete: @escaping () -> Void) {}
    func setCompleted() {}
}
