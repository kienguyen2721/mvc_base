//
//  DNFullHelper.swift
//  myHairID
//
//  Created by Nguyễn Trung Kiên on 13/8/25.
//



import Foundation
import IronSource
import JGProgressHUD

class DNFullHelper: DNAdBase {
    override func showAd(_ controller: UIViewController, complete: @escaping () -> Void) {
        _controller = controller
        _complete = complete
        
        IronSource.setLevelPlayInterstitialDelegate(self)

        if IronSource.hasInterstitial() {
            IronSource.showInterstitial(with: _controller)
        } else {
            setCompleted()
        }
    }
    
    override func setCompleted() {
        _complete?()
        IronSource.loadInterstitial()
    }
}

extension DNFullHelper: LevelPlayInterstitialDelegate {
    func didLoad(with adInfo: ISAdInfo!) {}
    
    func didFailToLoadWithError(_ error: (any Error)!) {}
    
    func didOpen(with adInfo: ISAdInfo!) {}
    
    func didShow(with adInfo: ISAdInfo!) {}
    
    func didFailToShowWithError(_ error: (any Error)!, andAdInfo adInfo: ISAdInfo!) {
        setCompleted()
    }
    
    func didClick(with adInfo: ISAdInfo!) {}
    
    func didClose(with adInfo: ISAdInfo!) {
        setCompleted()
    }
}
