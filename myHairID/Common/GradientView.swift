//
//  GradientView.swift
//  myHairID
//
//  Created by Nguyễn Trung Kiên on 13/8/25.
//

import Foundation
import Foundation

import Foundation
import UIKit

class GradientView: UIView {
    private let gradientLayer = CAGradientLayer()
    private let shapeLayer = CAShapeLayer()

    /// Tùy chỉnh màu gradient, độ dày viền và bo góc
    init(colors: [CGColor], lineWidth: CGFloat, cornerRadius: CGFloat, startPoint: CGPoint, endPoint: CGPoint, locations: [NSNumber]?) {
        super.init(frame: .zero)
        setupGradientBorder(colors: colors, lineWidth: lineWidth, cornerRadius: cornerRadius, startPoint: startPoint, endPoint: endPoint, locations: locations)
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    /// Thiết lập viền gradient
    func setupGradientBorder(colors: [CGColor], lineWidth: CGFloat, cornerRadius: CGFloat, startPoint: CGPoint, endPoint: CGPoint, locations: [NSNumber]?) {
        // Thiết lập gradient layer
        gradientLayer.colors = colors
//        gradientLayer.startPoint = CGPoint(x: 0.5, y: 0)
//        gradientLayer.locations = [0, 0.42, 0.6, 1.0]
//        gradientLayer.endPoint = CGPoint(x: 0.5, y: 1)
        gradientLayer.startPoint = startPoint
        gradientLayer.locations = locations
        gradientLayer.endPoint = endPoint
        layer.addSublayer(gradientLayer)

        // Thiết lập shape layer để làm mask
        shapeLayer.lineWidth = lineWidth
        shapeLayer.fillColor = UIColor.clear.cgColor
        shapeLayer.strokeColor = UIColor.black.cgColor // Chỉ để làm mask
        shapeLayer.cornerRadius = cornerRadius
        gradientLayer.mask = shapeLayer
    }

    /// Cập nhật kích thước và đường dẫn của viền khi layout
    override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.frame = bounds
        let path = UIBezierPath(roundedRect: bounds.insetBy(dx: shapeLayer.lineWidth / 2, dy: shapeLayer.lineWidth / 2), cornerRadius: layer.cornerRadius)
        shapeLayer.path = path.cgPath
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
