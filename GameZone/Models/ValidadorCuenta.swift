//
//  ValidadorCuenta.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import Foundation

/// Reglas de los campos de login y registro.
enum ValidadorCuenta {

    /// Regresa el mensaje de error, o nil si el dato está bien.
    static func errorDeUsuario(_ texto: String) -> String? {
        let limpio = texto.trimmingCharacters(in: .whitespacesAndNewlines)

        if limpio.isEmpty {
            return "Escribe tu correo o usuario"
        }
        if limpio.contains("@") {
            let formato = #"^[^\s@]+@[^\s@]+\.[^\s@]{2,}$"#
            let esValido = limpio.range(of: formato, options: .regularExpression) != nil
            return esValido ? nil : "Revisa tu correo, por ejemplo: nombre@correo.com"
        }
        return limpio.count >= 3 ? nil : "El usuario lleva al menos 3 caracteres"
    }

    static func errorDeContrasena(_ texto: String) -> String? {
        if texto.isEmpty {
            return "Escribe tu contraseña"
        }
        return texto.count >= 6 ? nil : "La contraseña lleva al menos 6 caracteres"
    }

    static func errorDeConfirmacion(_ texto: String, contrasena: String) -> String? {
        if texto.isEmpty {
            return "Escribe otra vez tu contraseña"
        }
        return texto == contrasena ? nil : "Las contraseñas no son iguales"
    }
}
