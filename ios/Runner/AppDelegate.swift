import Flutter
import StoreKit
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private let geoChannelName = "com.ezpro.drawmusic/geo"
  private let reviewChannelName = "com.ezpro.drawmusic/review"

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    let messenger = engineBridge.applicationRegistrar.messenger()

    // 1. StoreKit storefront geo-routing channel
    let geoChannel = FlutterMethodChannel(
      name: geoChannelName,
      binaryMessenger: messenger
    )
    geoChannel.setMethodCallHandler { call, result in
      guard call.method == "getStorefrontCountryCode" else {
        result(FlutterMethodNotImplemented)
        return
      }
      Task {
        var code: String?
        if #available(iOS 15.0, *) {
          code = await Storefront.current?.countryCode
        }
        if code == nil {
          code = SKPaymentQueue.default().storefront?.countryCode
        }
        if code == nil {
          if #available(iOS 16.0, *) {
            code = Locale.current.region?.identifier
          } else {
            code = Locale.current.regionCode
          }
        }
        await MainActor.run {
          result(code?.uppercased())
        }
      }
    }

    // 2. Native Apple StoreKit In-App Review channel (App Store Guidelines 1.1.7 / 5.6.1)
    let reviewChannel = FlutterMethodChannel(
      name: reviewChannelName,
      binaryMessenger: messenger
    )
    reviewChannel.setMethodCallHandler { call, result in
      guard call.method == "requestInAppReview" else {
        result(FlutterMethodNotImplemented)
        return
      }
      DispatchQueue.main.async {
        let activeScene = UIApplication.shared.connectedScenes
          .compactMap { $0 as? UIWindowScene }
          .first { $0.activationState == .foregroundActive }
          ?? UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .first
        if let scene = activeScene {
          SKStoreReviewController.requestReview(in: scene)
          result(true)
        } else {
          result(false)
        }
      }
    }
  }
}
