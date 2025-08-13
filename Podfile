# Uncomment the next line to define a global platform for your project
platform :ios, '15.0'
use_frameworks!

target 'myHairID' do
  pod 'SwifterSwift'
  pod 'FCFileManager'
  pod 'SnapKit', '~> 5.6.0'
  pod 'ChameleonFramework'
  pod 'FSPagerView'
  pod 'Then'
  pod 'lottie-ios'
  pod 'Spring', :git => 'https://github.com/MussaCharles/Spring.git'
  pod 'SDWebImage', '~> 5.0'
  pod 'SwiftNotificationCenter'
  pod 'SwiftyUserDefaults', '~> 5.0'
  pod 'SDCAlertView'
  pod 'R.swift', '6.1.0'
  pod 'JGProgressHUD'
  pod 'SwiftyStoreKit'
  pod 'SwiftNotificationCenter'
  pod 'UIView+Shimmer'
  pod 'SwiftyShadow', '~> 1.7.0'
  pod 'SwiftyBeaver'
  pod 'RealmSwift', '~> 10.25.2'
  pod 'Permission/Photos'
  pod 'Permission/Camera'
  pod "SwiftRater"
  pod 'Moya', '~> 14.0'
  pod 'ObjectMapper'
  pod 'SwiftyJSON'
  pod 'CryptoSwift', '~> 1.4.1'
  pod 'DZNEmptyDataSet'
  pod 'CameraKit-iOS'
  pod 'QCropper'
  pod 'Firebase/Core', '10.24.0'
  pod 'Firebase/Analytics', '10.24.0'
  pod 'Firebase/RemoteConfig', '10.24.0'
  pod 'Firebase/Crashlytics', '10.24.0'
  pod 'Firebase/AnalyticsWithoutAdIdSupport'
  pod 'FFPopup'

  
  pod 'YandexMobileMetrica', '4.2.0'
  
  pod 'BottomSheet', :git => 'https://github.com/joomcode/BottomSheet'
  pod 'EmptyDataSet-Swift', '~> 5.0.0'
  pod 'IQKeyboardManagerSwift'
  pod 'SwiftyAttributes'
  
  #Ironsource SDK
  pod 'IronSourceSDK','8.0.0.0'
  pod 'IronSourceAdQualitySDK','7.19.2'
  
  
  #pod 'SparkUI', :git => 'https://github.com/rebeloper/SparkUI.git'
  
end


# NOTE
# KHI SU DUNG SIMULATOR M1 -> ENABLE VALID_ARCHS
# PROJECT -> BUILD SETTINGS -> EXCLUDED_ARC: ARM64
#
# NEU BUILD TREN REAL DEVICE THI DISABLE
#
post_install do |installer|
  # fix xcode 15 DT_TOOLCHAIN_DIR - remove after fix oficially - https://github.com/CocoaPods/CocoaPods/issues/12065
  installer.aggregate_targets.each do |target|
      target.xcconfigs.each do |variant, xcconfig|
      xcconfig_path = target.client_root + target.xcconfig_relative_path(variant)
      IO.write(xcconfig_path, IO.read(xcconfig_path).gsub("DT_TOOLCHAIN_DIR", "TOOLCHAIN_DIR"))
      end
  end
  
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
#      config.build_settings['VALID_ARCHS'] = 'arm64, arm64e, x86_64'
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.0'
    end
  end

  installer.pods_project.build_configurations.each do |config|
    config.build_settings["EXCLUDED_ARCHS[sdk=iphonesimulator*]"] = "arm64"
  end

  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      if config.base_configuration_reference.is_a? Xcodeproj::Project::Object::PBXFileReference
          xcconfig_path = config.base_configuration_reference.real_path
          IO.write(xcconfig_path, IO.read(xcconfig_path).gsub("DT_TOOLCHAIN_DIR", "TOOLCHAIN_DIR"))
      end
    end
  end
end



