//
//  DNAdHelper.swift
//  myHairID
//
//  Created by Nguyễn Trung Kiên on 13/8/25.
//



import Foundation
import IronSource

protocol IAdHelper {
    func showFull(_ vc: UIViewController, complete: @escaping () -> Void)
    func showReward(_ vc: UIViewController, complete: @escaping () -> Void)
}

class DNAdHelper: NSObject, IAdHelper, ISInitializationDelegate {
    // Singleton
    static let shared = DNAdHelper()
     
    private lazy var full: DNAdBase = DNFullHelper()
    private lazy var reward: DNAdBase = DNRewardHelper()
    
    // Gọi hàm này ở AppDelegate
    // 119598785 = test key
    func config(appKey: String) {
        IronSource.initWithAppKey(appKey, delegate: self)
        ISIntegrationHelper.validateIntegration()
 
        /**
         Nếu tích hợp Ironsource x Admob thì bỏ comment dòng này và
         thêm pod: pod 'IronSourceAdMobAdapter','4.3.54.0'
         info plist thêm:
         <key>GADApplicationIdentifier</key>
         <string>[APP_ID]</string>
         tham khảo tại link: https://developers.is.com/ironsource-mobile/ios/admob-mediation-guide/#step-4
            
         tham khảo iOS Privacy:
         https://developers.is.com/ironsource-mobile/ios/ios-privacy-settings-and-configurations/#step-5
         
         sk Adnetwork:
         https://developers.is.com/ironsource-mobile/ios/managing-skadnetwork-ids/
         
         */
        
//        IronSource.setMetaDataWithKey("AdMob_TFCD", value: "false")
//        IronSource.setMetaDataWithKey("AdMob_TFUA", value: "false")
//        IronSource.setMetaDataWithKey("AdMob_MaxContentRating", value: "MAX_AD_CONTENT_RATING_MA")
//
    
        IronSource.loadInterstitial()
        IronSource.loadRewardedVideo()
    }
    
    // MARK: - ISInitializationDelegate

    func initializationDidComplete() {
        // Completed
        log.debug("ISInitializationDelegate completed")
    }
    
    // MARK: - IAdHelper

    // Hiển thị quảng cáo full gọi hàm này
    func showFull(_ vc: UIViewController, complete: @escaping () -> Void) {
        if DNRemoteModel.shouldShowAds() {
            full.showAd(vc, complete: complete)
        } else {
            complete()
        }
    }
    
    // Hiển thị quảng cáo reward gọi hàm này
    func showReward(_ vc: UIViewController, complete: @escaping () -> Void) {
        if DNRemoteModel.enableAds {
            reward.showAd(vc, complete: complete)
        } else {
            complete()
        }
    }
    
    // Hiển thị quảng cáo thưởng trước, nếu không có thì hiển thị quảng cáo toàn màn hình
    func showRewardedOrInterstitialAdIfAvailable(_ vc: UIViewController, complete: @escaping () -> Void) {
        if IronSource.hasRewardedVideo() {
            reward.showAd(vc, complete: complete)
        } else if IronSource.hasInterstitial() {
            full.showAd(vc, complete: complete)
        } else {
            complete()
        }
    }
}
