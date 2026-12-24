//
//  Cuentas.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import Foundation
import Security

/// Guarda las cuentas en el Llavero (Keychain), la caja fuerte del iPhone.
/// Las cuentas viven solo en este dispositivo.
enum Cuentas {

    enum Acceso {
        case correcto
        case noExiste
        case contrasenaIncorrecta
    }

    private static let servicio = "GameZone.cuentas"

    /// "  Eduardo " y "eduardo" cuentan como el mismo usuario.
    static func normalizar(_ usuario: String) -> String {
        usuario.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    }

    static func existe(_ usuario: String) -> Bool {
        leerContrasena(de: usuario) != nil
    }

    static func revisar(usuario: String, contrasena: String) -> Acceso {
        guard let guardada = leerContrasena(de: usuario) else {
            return .noExiste
        }
        return guardada == contrasena ? .correcto : .contrasenaIncorrecta
    }

    /// Regresa false si la cuenta no se pudo guardar.
    static func crear(usuario: String, contrasena: String) -> Bool {
        var datos = busqueda(de: usuario)
        datos[kSecValueData as String] = Data(contrasena.utf8)
        datos[kSecAttrAccessible as String] = kSecAttrAccessibleWhenUnlockedThisDeviceOnly
        return SecItemAdd(datos as CFDictionary, nil) == errSecSuccess
    }

    /// Crea la cuenta de prueba la primera vez que se abre la app.
    static func crearCuentaDePrueba() {
        guard !existe("demo") else { return }
        _ = crear(usuario: "demo", contrasena: "gamer123")
    }

    private static func leerContrasena(de usuario: String) -> String? {
        var consulta = busqueda(de: usuario)
        consulta[kSecReturnData as String] = true
        consulta[kSecMatchLimit as String] = kSecMatchLimitOne

        var resultado: CFTypeRef?
        let estado = SecItemCopyMatching(consulta as CFDictionary, &resultado)
        guard estado == errSecSuccess, let datos = resultado as? Data else {
            return nil
        }
        return String(data: datos, encoding: .utf8)
    }

    private static func busqueda(de usuario: String) -> [String: Any] {
        [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: servicio,
            kSecAttrAccount as String: normalizar(usuario)
        ]
    }
}
