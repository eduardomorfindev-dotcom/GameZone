//
//  Navegador.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

/// Decide qué pantalla se ve primero: el login o el catálogo.
final class Navegador {

    private let ventana: UIWindow

    init(ventana: UIWindow) {
        self.ventana = ventana
    }

    func iniciar() {
        if let usuario = Sesion.usuarioActivo {
            ventana.rootViewController = crearCatalogo(usuario: usuario)
        } else {
            ventana.rootViewController = crearLogin()
        }
        ventana.makeKeyAndVisible()
    }

    private func crearLogin() -> UIViewController {
        let login = LoginViewController()
        login.alEntrar = { [weak self] usuario in
            guard let self else { return }
            self.cambiar(a: self.crearCatalogo(usuario: usuario))
        }
        return UINavigationController(rootViewController: login)
    }

    private func crearCatalogo(usuario: String) -> UIViewController {
        let catalogo = CatalogoViewController(usuario: usuario)
        catalogo.alCerrarSesion = { [weak self] in
            guard let self else { return }
            Sesion.cerrar()
            self.cambiar(a: self.crearLogin())
        }
        return UINavigationController(rootViewController: catalogo)
    }

    private func cambiar(a pantalla: UIViewController) {
        UIView.transition(with: ventana, duration: 0.35, options: .transitionCrossDissolve) {
            self.ventana.rootViewController = pantalla
        }
    }
}
