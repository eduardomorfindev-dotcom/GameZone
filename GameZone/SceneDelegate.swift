//
//  SceneDelegate.swift
//  GameZone
//
//  Created by Pedro on 19/11/26.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        // 1. Pedimos el marco donde se dibuja la app
        guard let windowScene = (scene as? UIWindowScene) else { return }

        // 2. Creamos la ventana dentro de ese marco
        let window = UIWindow(windowScene: windowScene)

        // 3. Le decimos cuál es la primera pantalla
        window.rootViewController = ViewController()

        // 4. Abrimos la ventana para que se vea
        window.makeKeyAndVisible()

        // 5. Guardamos la ventana para que iOS no la tire
        self.window = window
    }

    func sceneDidDisconnect(_ scene: UIScene) {
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
    }

    func sceneWillResignActive(_ scene: UIScene) {
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
    }
}
