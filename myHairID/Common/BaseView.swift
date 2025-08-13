//
//  BaseView.swift
//  myHairID
//
//  Created by Nguyễn Trung Kiên on 13/8/25.
//

import Foundation
import Foundation
import UIKit

class BaseView: UIView {
    
    // MARK: Properties
    // MARK: Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        self.commonInit()
    }
    
    // MARK: Common init
    
    /// Hàm khởi tạo view chung, mọi view trong dự án phải được kết thừa từ BaseView
    /// from the given components.
    ///
    func commonInit() {
        fromNib()
    }
    
    deinit {
        print("Deinit: " + String(describing: type(of: self)))
    }
}
