import UIKit
import SwiftUI

@available(iOS 15.0, *)
@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {

        // If the app isn't using UIScene (no Application Scene Manifest), set up the window here.
        if #available(iOS 13.0, *) {
            if !UIApplication.shared.supportsMultipleScenes {
                let window = UIWindow(frame: UIScreen.main.bounds)
                window.backgroundColor = .systemBackground
                window.rootViewController = UIHostingController(rootView: MainTabBar())
                window.makeKeyAndVisible()
                self.window = window
                print("AppDelegate: Window made key and visible (no scenes)")
            } else {
                print("AppDelegate: Scenes enabled; SceneDelegate will create the window")
            }
        } else {
            let window = UIWindow(frame: UIScreen.main.bounds)
            window.backgroundColor = .systemBackground
            window.rootViewController = UIHostingController(rootView: MainTabBar())
            window.makeKeyAndVisible()
            self.window = window
            print("AppDelegate: Window made key and visible (iOS < 13)")
        }

        return true
    }

    // MARK: - UIScene Support
    func application(
        _ application: UIApplication,
        configurationForConnecting connectingSceneSession: UISceneSession,
        options: UIScene.ConnectionOptions
    ) -> UISceneConfiguration {

        let config = UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
        config.delegateClass = SceneDelegate.self
        return config
    }
}







import UIKit
import SwiftUI

@available(iOS 15.0, *)
class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {

        guard let windowScene = scene as? UIWindowScene else { return }
        print("SceneDelegate: willConnectTo called with windowScene = \(windowScene)")

        let window = UIWindow(windowScene: windowScene)
        window.backgroundColor = .systemBackground

        let contentView = MainTabBar()

        window.rootViewController = UIHostingController(rootView: contentView)
        self.window = window
        window.makeKeyAndVisible()
        print("SceneDelegate: window made key and visible")
    }
}
