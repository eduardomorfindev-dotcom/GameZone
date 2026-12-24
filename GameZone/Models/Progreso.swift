//
//  Progreso.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import Foundation

/// Una partida terminada que se guarda en el historial.
struct PartidaGuardada: Codable {
    let juegoID: String
    let puntos: Int
    let fecha: Date
}

/// Favoritos, récords e historial de un usuario.
struct Progreso {

    private let usuario: String
    private let memoria: UserDefaults
    private let maximoHistorial = 50

    init(usuario: String, memoria: UserDefaults = .standard) {
        self.usuario = Cuentas.normalizar(usuario)
        self.memoria = memoria
    }

    // MARK: - Favoritos

    var favoritos: Set<String> {
        Set(memoria.stringArray(forKey: clave("favoritos")) ?? [])
    }

    func cambiarFavorito(_ juegoID: String) {
        var nuevos = favoritos
        if nuevos.contains(juegoID) {
            nuevos.remove(juegoID)
        } else {
            nuevos.insert(juegoID)
        }
        memoria.set(Array(nuevos), forKey: clave("favoritos"))
    }

    // MARK: - Récords

    func record(de juegoID: String) -> Int {
        memoria.integer(forKey: clave("record.\(juegoID)"))
    }

    /// Suma de los récords de todos los juegos.
    var puntosTotales: Int {
        Catalogo.juegos.reduce(0) { $0 + record(de: $1.id) }
    }

    // MARK: - Historial

    /// Las partidas más recientes van primero.
    var historial: [PartidaGuardada] {
        guard let datos = memoria.data(forKey: clave("historial")) else { return [] }
        return (try? JSONDecoder().decode([PartidaGuardada].self, from: datos)) ?? []
    }

    /// Guarda la partida. Regresa true si fue un récord nuevo.
    func guardarPartida(juegoID: String, puntos: Int) -> Bool {
        let nueva = PartidaGuardada(juegoID: juegoID, puntos: puntos, fecha: Date())
        let partidas = Array(([nueva] + historial).prefix(maximoHistorial))
        if let datos = try? JSONEncoder().encode(partidas) {
            memoria.set(datos, forKey: clave("historial"))
        }

        guard puntos > record(de: juegoID) else { return false }
        memoria.set(puntos, forKey: clave("record.\(juegoID)"))
        return true
    }

    func borrarHistorial() {
        memoria.removeObject(forKey: clave("historial"))
    }

    private func clave(_ nombre: String) -> String {
        "progreso.\(usuario).\(nombre)"
    }
}
