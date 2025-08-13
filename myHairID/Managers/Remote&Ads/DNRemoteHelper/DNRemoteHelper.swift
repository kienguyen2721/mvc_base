//
//  DNRemoteHelper.swift
//  myHairID
//
//  Created by Nguyễn Trung Kiên on 13/8/25.
//


import Firebase
import FirebaseRemoteConfig
import Foundation

/**
    Không sử dụng json nữa mà chuyển qua để key value cho dễ xử lý
 **/

class DNRemoteModel {
    
    // Thêm các key vào đây
    
    static var freeCount: Int = 1
    static var start = 1
    static var loop = 3
    static var enableAds = true

    // Mặc định
    static private var counter = 0

    // Kiểm tra xem có đủ điều kiện show quảng cáo không
    static func shouldShowAds() -> Bool {
        if enableAds == false {
            return false
        }
        counter += 1
        return (counter == start || counter >= start && (counter - start) % loop == 0)
    }
}

class DNRemoteHelper: NSObject {
    private var remoteConfig: RemoteConfig!

    static let shared: DNRemoteHelper = .init()

    func config() {
        // Thiết lập Remote Config
        remoteConfig = RemoteConfig.remoteConfig()

        // Tùy chọn cài đặt Remote Config
        let settings = RemoteConfigSettings()
        settings.minimumFetchInterval = 3600 // Thời gian lấy lại dữ liệu tối thiểu là 1 giờ
        remoteConfig.configSettings = settings

        // Cài đặt giá trị mặc định (tùy chọn)
        remoteConfig.setDefaults(fromPlist: "RemoteConfigDefaults")

        // Lấy dữ liệu từ Remote Config
        fetchRemoteConfig()
    }

    private func fetchRemoteConfig() {
        remoteConfig.fetch { [weak self] status, error in
            if status == .success {
                print("Config fetched!")
                self?.remoteConfig.activate { _, _ in
                    // Xử lý sau khi kích hoạt config
                    self?.applyRemoteConfig()
                }
            } else {
                print("Config not fetched")
                print("Error: \(error?.localizedDescription ?? "No error available.")")
            }
        }
    }

    private func applyRemoteConfig() {
        // Sử dụng giá trị từ Remote Config
        let start = remoteConfig["start"].numberValue.intValue
        let loop = remoteConfig["loop"].numberValue.intValue
        let enableAds = remoteConfig["enableAds"].boolValue
//        let freeCount = remoteConfig["freeCount"].numberValue.intValue

        
        DNRemoteModel.start = start
        DNRemoteModel.loop = loop
        DNRemoteModel.enableAds = enableAds
//        DNRemoteModel.freeCount = freeCount

        log.debug("Start \(DNRemoteModel.start)")
        log.debug("Loop \(DNRemoteModel.loop)")
        log.debug("Enable ads: \(DNRemoteModel.enableAds)")
        log.debug("Free count: \(DNRemoteModel.freeCount)")

    }
}
