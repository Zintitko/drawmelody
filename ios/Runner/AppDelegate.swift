import Flutter
import StoreKit
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private let reviewChannelName = "draw.melody/review"

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    let messenger = engineBridge.applicationRegistrar.messenger()

    // Native Apple StoreKit In-App Review channel (App Store Guidelines 1.1.7 / 5.6.1)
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
