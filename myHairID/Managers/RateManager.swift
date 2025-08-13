//
//  RateManager.swift
//  myHairID
//
//  Created by Nguyễn Trung Kiên on 13/8/25.
//

import Foundation
import Foundation
import SwiftRater
import SwiftyBeaver

let log = SwiftyBeaver.self

class RateManager: NSObject {
    static let shared = RateManager()

    func config() {
        SwiftRater.daysUntilPrompt = 7
        SwiftRater.usesUntilPrompt = 10
        SwiftRater.significantUsesUntilPrompt = 3
        SwiftRater.daysBeforeReminding = 1
        SwiftRater.showLaterButton = true
        SwiftRater.appID = K_APP_ID
        #if DEBUG
        SwiftRater.debugMode = true // need to set false when submitting to AppStore!!
        #endif
        SwiftRater.appLaunched()
    }

    func requestRate() {}
}
