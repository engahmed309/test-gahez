import UIKit
import Flutter
import GoogleMaps   // ⬅️ أضف الاستيراد

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

    // // ⬅️ فعّل Google Maps بمفتاح الـ API
    GMSServices.provideAPIKey("AIzaSyBx10ci4eMaIGUs9BEe4wPzs2dZuclIeD0")

    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
