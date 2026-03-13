import Flutter
import UIKit

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)

   if #available(iOS 10.0, *) {
     UNUserNotificationCenter.current().delegate = self as? UNUserNotificationCenterDelegate
   }

    // schedule notification
    // Konfigurasi di bawah ini akan membatalkan semua notifikasi lama. Hal ini berguna bagi perangkat iOS versi lama (di bawah 10), 
    // agar notifikasi tidak tersangkut dan terus bermunculan (menjadi zombie) setelah aplikasi kita di-uninstall oleh pengguna.
    if(!UserDefaults.standard.bool(forKey: "Notification")) {
      UIApplication.shared.cancelAllLocalNotifications()
      UserDefaults.standard.set(true, forKey: "Notification")
    }

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
