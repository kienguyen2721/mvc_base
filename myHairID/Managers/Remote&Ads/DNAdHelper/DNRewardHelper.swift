//
//  DNRewardHelper.swift
//  myHairID
//
//  Created by Nguyễn Trung Kiên on 13/8/25.
//



import Foundation
import IronSource
import JGProgressHUD

class DNRewardHelper: DNAdBase {
    override func showAd(_ controller: UIViewController, complete: @escaping () -> Void) {
        _controller = controller
        _complete = complete
        
        IronSource.setLevelPlayRewardedVideoManualDelegate(self)
        
        if IronSource.hasRewardedVideo() {
            IronSource.showRewardedVideo(with: _controller)
        } else {
            setCompleted()
        }
    }
    
    override func setCompleted() {
        _complete?()
        IronSource.loadRewardedVideo()
    }
}

extension DNRewardHelper: LevelPlayRewardedVideoManualDelegate {
    func didLoad(with adInfo: ISAdInfo!) {}
    
    func didFailToLoadWithError(_ error: (any Error)!) {}
    
    func didOpen(with adInfo: ISAdInfo!) {}
    
    func didReceiveReward(forPlacement placementInfo: ISPlacementInfo!, with adInfo: ISAdInfo!) {}
    
    func didFailToShowWithError(_ error: (any Error)!, andAdInfo adInfo: ISAdInfo!) {
        setCompleted()
    }
    
    func didClick(_ placementInfo: ISPlacementInfo!, with adInfo: ISAdInfo!) {}
    
    func didClose(with adInfo: ISAdInfo!) {
        setCompleted()
    }
}
