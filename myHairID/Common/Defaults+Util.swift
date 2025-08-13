//
//  Defaults+Util.swift
//  myHairID
//
//  Created by Nguyễn Trung Kiên on 13/8/25.
//

import Foundation

import Foundation
import SwiftyUserDefaults

// Lưu giá trị vào UserDefault
extension DefaultsKeys {
    /// Số lần mở app
    var applaunch: DefaultsKey<Int> { .init("applaunch", defaultValue: 0) }

    /// Cở kiểm tra xem đã hiển thị xin rate khi có kết quả hay chưa
    var firstRate: DefaultsKey<Bool> { .init("firstRate", defaultValue: false) }

    /// Cờ đếm số lần free trial
    var trialCount: DefaultsKey<Int> { .init("trialCount", defaultValue: 0) }

    /// Cờ ghi loại tóc
    var hairType: DefaultsKey<String> { .init("hairType", defaultValue: "Hair loss or thinning") }

    /// Cờ kiểm tra xem user hoàn thành xem màn dẫn hay chưa
    var isCompleteOnBoarding: DefaultsKey<Bool> { .init("isCompleteOnBoarding", defaultValue: false) }

    /// Cờ quét lần đầu tiên
    var isScanTheFirstTime: DefaultsKey<Bool> { .init("isScanTheFirstTime", defaultValue: false) }

    /// Ngày bắt đầu khi isScanTheFirstTime = true
    var scanFirstTimeDate: DefaultsKey<Date?> { .init("scanFirstTimeDate", defaultValue: nil) }
}

class DefaultsUtil: NSObject {
    /// Cài đặt lại bộ đếm số lần mở app
    static func setDefaultAppLaunch() {
        #if DEBUG
        Defaults[\.applaunch] = 0
        #endif
    }

    /// Tăng bộ đếm số lần mở app
    static func incrementAppLaunch() {
        Defaults[\.applaunch] += 1
    }

    /// Xin rate khi mở app lần thứ 3 - 6 - 9
    /// Hàm này phụ thuộc vào việc đếm số lượng " applaunch " ở trên
    /// Thông thường được gọi ở màn hình " HomeVC ", gọi hàm này trong hàm viewDidLoad , và phải delay 0.5s
    static func isValidOpenAppRate() -> Bool {
        let count = Defaults[\.applaunch]
        if count == 3 || count == 6 || count == 9 {
            return true
        } else {
            return false
        }
    }

    /// Xin rate khi user lưu ảnh,  hoặc ở màn hình result
    static func canShowFirstRate() -> Bool {
        if Defaults[\.firstRate] == false {
            Defaults[\.firstRate] = true
            return true
        } else {
            return false
        }
    }
    static func setHairType(_ type: String) {
        Defaults[\.hairType] = type
    }
    /// Kiểm tra xem user còn có thể dùng free được không?
    static func isValidFreeTrial() -> Bool {
        let freeCount = DNRemoteModel.freeCount
        if Defaults[\.trialCount] < freeCount {
            return true
        }
        return false
    }

    /// Tăng số lần sử dụng free trial
    static func inCrementFreeTrial() {
        Defaults[\.trialCount] += 1
    }

    /// Lấy số lần free trial
    static func getFreeTrialCount() -> Int {
        return Defaults[\.trialCount]
    }

    /// Lấy content hieenj taij
    static func getContentHair() -> String {
        return Defaults[\.hairType]
    }

    /// Kiểm tra xem user đã xem 3 màn dẫn hay chưa
    static func isCompleteOnboarding() -> Bool {
        return Defaults[\.isCompleteOnBoarding]
    }

    /// Gọi hàm này khi user hoàn thành xem 3 màn dẫn ( có thể gọi là intro ). Thông thường gọi ở màn hình HomeVC, hàm viewDidLoad
    static func completeOnboarding() {
        Defaults[\.isCompleteOnBoarding] = true
    }

    /// Huỷ toàn bộ việc user xem màn dẫn, hàm này chỉ dành cho khi DEBUG
    static func setDefaultCompleteOnboarding() {
        #if DEBUG
        Defaults[\.isCompleteOnBoarding] = false
        #endif
    }
    
    
    /// Đặt isScanTheFirstTime = true và lưu thời điểm
    static func setScanFirstTime() {
        Defaults[\.isScanTheFirstTime] = true
        Defaults[\.scanFirstTimeDate] = Date()
    }
    
    /// Kiểm tra và reset isScanTheFirstTime nếu đã qua >= 5 ngày
    static func checkAndUpdateScanFirstTime() {
        guard Defaults[\.isScanTheFirstTime],
              let savedDate = Defaults[\.scanFirstTimeDate] else { return }
        
        let daysPassed = Calendar.current.dateComponents([.day], from: savedDate, to: Date()).day ?? 0
        if daysPassed >= 5 {
            Defaults[\.isScanTheFirstTime] = false
            Defaults[\.scanFirstTimeDate] = nil
        }
    }
    
    /// Lấy trạng thái hiện tại
    static func isScanFirstTime() -> Bool {
        return Defaults[\.isScanTheFirstTime]
    }
    
    /// Test: giả lập đã qua 5 ngày kể từ lần đầu scan
    static func simulateFiveDaysPassed() {
        // Chắc chắn đang ở trạng thái scan lần đầu
        Defaults[\.isScanTheFirstTime] = true
        
        // Lùi ngày lưu xuống 5 ngày trước
        if let fiveDaysAgo = Calendar.current.date(byAdding: .day, value: -5, to: Date()) {
            Defaults[\.scanFirstTimeDate] = fiveDaysAgo
        }
    }
}
