//
//  BaseVC.swift
//  myHairID
//
//  Created by Nguyễn Trung Kiên on 13/8/25.
//



import Foundation
import JGProgressHUD
import SafariServices
import SDCAlertView
import StoreKit
import SwiftRater
import UIKit
import MessageUI

class BaseVC: UIViewController {
    let hud = JGProgressHUD()

    override func viewDidLoad() {
        super.viewDidLoad()

        // Cấu hình loading view
        hud.textLabel.text = "Loading"
        hud.style = .dark
        /// Cách sử dụng:
        /// hud.show(in: self.view)
        /// hud.dismiss(afterDelay: 3.0)
    }

    deinit {
        print("\(type(of: self)): Deinited")
    }

    func showLoading() {
        DispatchQueue.main.async {
            self.hud.show(in: self.view)
        }
    }

    func hideLoading() {
        DispatchQueue.main.async {
            self.hud.dismiss(animated: true)
        }
    }
}

extension BaseVC {
    // Controller nào cần bắt sự kiện UIApplication.didBecomeActiveNotification thì gọi vào viewDidLoad
    func addObservers() {
        NotificationCenter.default.addObserver(self,
                                               selector: #selector(applicationDidBecomeActive),
                                               name: UIApplication.didBecomeActiveNotification,
                                               object: nil)
    }

    // Khi ấn backButton cần gọi hàm này để huỷ Observer NotificationCenter, nếu không gọi, app sẽ dễ bị leak memory
    func removeObservers() {
        NotificationCenter.default.removeObserver(self, name: UIApplication.didBecomeActiveNotification, object: nil)
    }

    // Override hàm này ở các subcontroller để bắt sự kiện UIApplication.didBecomeActiveNotification
    @objc func applicationDidBecomeActive() {
        // Code
    }
}

// MARK: - Ad

extension BaseVC {
    ///  Hiển thị quảng cáo xen giữa
    func showFull(comlete: @escaping BFComplete) {
        if Payer.shared.isPurchased {
            comlete()
        } else {
            DNAdHelper.shared.showReward(self, complete: comlete)

        }
    }

    /// Hiển thị quảng cáo xem video để nhận thưởng
    func showReward(complete: @escaping BFComplete, failure: @escaping BFFailure) {
        if Payer.shared.isPurchased {
            complete()
        } else {
            DNAdHelper.shared.showReward(self, complete: complete)
        }
    }
}

// MARK: - In-App Review

extension BaseVC {
    /// Yêu cầu user rate ứng dụng
    func requestInAppReview() {
        DispatchQueue.main.asyncAfter(deadline: .now(), execute: {
            SKStoreReviewController.requestReview()
        })
    }

    /// Hàm hiển thị xin rate trong settings
    /// Chỉ sử dụng hàm này trong màn hình SettingVC
    func alertRequestReview() {
        SwiftRater.rateApp(host: self)
    }
}

// MARK: - Network connections

extension BaseVC {
    /// Kiểm tra trạng thái kết nối mạng
    func checkConnectionStatus() -> Bool {
        let status = Reach().connectionStatus()
        switch status {
        case .unknown, .offline:
            print("Not connected")
            return false
        case .online(.wwan):
            print("Connected via WWAN")
            return true
        case .online(.wiFi):
            print("Connected via WiFi")
            return true
        }
    }
}

extension BaseVC {
    /// Đặt một controller làm Root
    ///
    ///
    /// - Parameters:
    ///     - vc: ViewController đích
    ///     - animate: Cho phép thực hiện hoạt ảnh, mặc định là true
    ///
    ///
    func setRootViewController(_ vc: UIViewController, animate: Bool = true) {
        guard animate, let window = appDelegate.window else {
            appDelegate.window!.rootViewController = vc
            appDelegate.window!.makeKeyAndVisible()
            return
        }

        let nav = UINavigationController(rootViewController: vc)
        nav.isNavigationBarHidden = true
        window.rootViewController = nav
        window.makeKeyAndVisible()
        UIView.transition(with: window,
                          duration: 0.3,
                          options: .transitionCrossDissolve,
                          animations: nil,
                          completion: nil)
    }
}

//: MARK: - Link

extension BaseVC {
    /// Mở một url string thông qua SFSafariViewController
    ///
    ///
    /// - Parameters:
    ///     - link: một đường dẫn có kiểu dữ liệu String
    ///
    ///
    func openLink(link: String) {
        let urlString = link
        if let url = URL(string: urlString) {
            let safariViewController = SFSafariViewController(url: url)
            present(
                safariViewController,
                animated: true,
                completion: nil
            )
        } else {
            AlertController.alert(withTitle: "URL Error", message: "Unable to open this URL", actionTitle: "OK")
        }
    }
}

//: MARK: - Link

extension BaseVC: SFSafariViewControllerDelegate, MFMailComposeViewControllerDelegate {
    
    // Gọi trong hàm Contact us
    func sendEmail() {
        if MFMailComposeViewController.canSendMail() {
            let mail = MFMailComposeViewController()
            mail.mailComposeDelegate = self
            mail.setToRecipients([K_EMAIL_SUPPORT])
            mail.setSubject(K_APP_NAME)
            mail.setMessageBody("<p>You are so awesome!</p>", isHTML: true)
            present(mail, animated: true)
        } else {
            showAlert()
        }
    }

    func mailComposeController(_ controller: MFMailComposeViewController, didFinishWith result: MFMailComposeResult, error: Error?) {
        controller.dismiss(animated: true)
    }

    // Hiển thị lỗi cần đăng nhập email
    func showAlert() {
        let alert = UIAlertController(title: "Oops, something went wrong!", message: "You need login email application", preferredStyle: .alert)

        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: { _ in
        }))
        present(alert, animated: true)
    }

    // Chia sẻ app
    func shareApp() {
        let text = K_LINK_APP
        let shareAll = [text] as [Any]
        let activityViewController = UIActivityViewController(activityItems: shareAll, applicationActivities: [])

        if UIDevice.current.userInterfaceIdiom == .pad {
            if let popup = activityViewController.popoverPresentationController {
                popup.sourceRect = CGRect(x: UIScreen.main.bounds.width / 2, y: UIScreen.main.bounds.height / 2, width: 0, height: 0)
                popup.sourceView = view
                popup.permittedArrowDirections = UIPopoverArrowDirection(rawValue: 0)
            }
        }
        activityViewController.popoverPresentationController?.sourceView = view
        present(activityViewController, animated: true, completion: nil)
    }
    
    // Chia sẻ ảnh và text
    func share(image: UIImage) {
        let text = K_LINK_APP
        let shareAll = [text, image] as [Any]
        let activityViewController = UIActivityViewController(activityItems: shareAll, applicationActivities: [])

        if UIDevice.current.userInterfaceIdiom == .pad {
            if let popup = activityViewController.popoverPresentationController {
                popup.sourceRect = CGRect(x: UIScreen.main.bounds.width / 2, y: UIScreen.main.bounds.height / 2, width: 0, height: 0)
                popup.sourceView = view
                popup.permittedArrowDirections = UIPopoverArrowDirection(rawValue: 0)
            }
        }
        activityViewController.popoverPresentationController?.sourceView = view
        present(activityViewController, animated: true, completion: nil)
    }
    
}
