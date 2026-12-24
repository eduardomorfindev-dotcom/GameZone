//
//  Sesion.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import Foundation

/// Recuerda quién tiene la sesión abierta, aunque se cierre la app.
enum Sesion {

    private static let clave = "sesion.usuario"

    static var usuarioActivo: String? {
        guard let usuario = UserDefaults.standard.string(forKey: clave),
              Cuentas.existe(usuario) else {
            return nil
        }
        return usuario
    }

    /// Si no se quiere recordar, la sesión dura hasta que se cierre la app.
    static func iniciar(usuario: String, recordar: Bool) {
        if recordar {
            UserDefaults.standard.set(usuario, forKey: clave)
        } else {
            cerrar()
        }
    }

    static func cerrar() {
        UserDefaults.standard.removeObject(forKey: clave)
    }
}
