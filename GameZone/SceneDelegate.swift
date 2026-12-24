//
//  SceneDelegate.swift
//  GameZone
//
//  Created by Pedro on 19/11/26.
//

import UIKit

/// Punto de entrada: crea la ventana y le deja el control al Navegador.
class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?
    private var navegador: Navegador?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        // 1. Pedimos el marco donde se dibuja la app
        guard let windowScene = (scene as? UIWindowScene) else { return }

        // 2. Creamos la ventana, siempre en modo oscuro
        let window = UIWindow(windowScene: windowScene)
        window.overrideUserInterfaceStyle = .dark
        window.tintColor = Tema.cian
        self.window = window

        // 3. Preparamos la cuenta de prueba
        Cuentas.crearCuentaDePrueba()

        // 4. El Navegador decide si abre el login o el catálogo
        let navegador = Navegador(ventana: window)
        self.navegador = navegador
        navegador.iniciar()
    }
}
