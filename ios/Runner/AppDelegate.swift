import Flutter
import StoreKit
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private let channelName = "gtvi.guide/storefront_geo"
  private let defaultAppStoreId = "6840161693"

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    let channel = FlutterMethodChannel(
      name: channelName,
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
    channel.setMethodCallHandler { [weak self] call, result in
      switch call.method {
      case "getStorefrontGeo":
        self?.resolveStorefrontGeo(result: result)
      case "requestNativeReview":
        self?.requestNativeReview(result: result)
      case "openStoreReviewPage":
        let args = call.arguments as? [String: Any]
        let appId = (args?["iosAppId"] as? String) ?? self?.defaultAppStoreId ?? "6840161693"
        self?.openAppStoreReview(appId: appId, result: result)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  private func requestNativeReview(result: @escaping FlutterResult) {
    DispatchQueue.main.async {
      if let scene = UIApplication.shared.connectedScenes
        .compactMap({ $0 as? UIWindowScene })
        .first(where: { $0.activationState == .foregroundActive })
      {
        if #available(iOS 18.0, *) {
          AppStore.requestReview(in: scene)
        } else {
          SKStoreReviewController.requestReview(in: scene)
        }
        result(true)
      } else {
        result(false)
      }
    }
  }

  private func openAppStoreReview(appId: String, result: @escaping FlutterResult) {
    let deepLink = URL(string: "itms-apps://itunes.apple.com/app/id\(appId)?action=write-review")
    let webFallback = URL(string: "https://apps.apple.com/app/id\(appId)?action=write-review")

    DispatchQueue.main.async {
      if let url = deepLink, UIApplication.shared.canOpenURL(url) {
        UIApplication.shared.open(url, options: [:]) { ok in result(ok) }
      } else if let url = webFallback {
        UIApplication.shared.open(url, options: [:]) { ok in result(ok) }
      } else {
        result(false)
      }
    }
  }

  private func resolveStorefrontGeo(result: @escaping FlutterResult) {
    if #available(iOS 15.0, *) {
      Task {
        if let storefront = await Storefront.current {
          DispatchQueue.main.async {
            result([
              "countryCode": storefront.countryCode.uppercased(),
              "source": "storekit2",
            ])
          }
          return
        }
        DispatchQueue.main.async {
          self.resolveStoreKit1OrLocale(result: result)
        }
      }
    } else {
      resolveStoreKit1OrLocale(result: result)
    }
  }

  private func resolveStoreKit1OrLocale(result: @escaping FlutterResult) {
    if let sk1Code = SKPaymentQueue.default().storefront?.countryCode, !sk1Code.isEmpty {
      result([
        "countryCode": sk1Code.uppercased(),
        "source": "storekit1",
      ])
      return
    }
    let localeCode: String
    if #available(iOS 16.0, *) {
      localeCode = Locale.current.region?.identifier.uppercased() ?? "US"
    } else {
      localeCode = Locale.current.regionCode?.uppercased() ?? "US"
    }
    result([
      "countryCode": localeCode,
      "source": "locale",
    ])
  }
}
