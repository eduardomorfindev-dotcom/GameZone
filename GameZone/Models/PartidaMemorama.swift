//
//  PartidaMemorama.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import Foundation

/// Reglas del memorama.
struct PartidaMemorama {

    struct Carta {
        let figura: String
        var estaAbierta = false
        var tienePareja = false
    }

    enum Jugada {
        case ignorada
        case primeraCarta
        case pareja
        case fallo(Int, Int)
    }

    static let figuras = [
        "gamecontroller.fill", "star.fill", "heart.fill", "bolt.fill",
        "flame.fill", "snowflake", "crown.fill", "leaf.fill"
    ]

    private(set) var cartas: [Carta]
    private(set) var movimientos = 0
    private var primera: Int?

    init() {
        cartas = (Self.figuras + Self.figuras).shuffled().map { Carta(figura: $0) }
    }

    var parejasTotales: Int { cartas.count / 2 }
    var parejasEncontradas: Int { cartas.filter { $0.tienePareja }.count / 2 }
    var terminada: Bool { parejasEncontradas == parejasTotales }

    /// Empieza en 100 y baja 4 puntos por cada movimiento de más.
    var resultado: ResultadoDeJuego {
        let movimientosDeMas = max(0, movimientos - parejasTotales)
        return ResultadoDeJuego(
            puntos: max(10, 100 - movimientosDeMas * 4),
            detalle: "Terminaste en \(movimientos) movimientos"
        )
    }

    mutating func voltear(_ indice: Int) -> Jugada {
        guard cartas.indices.contains(indice), !cartas[indice].estaAbierta else {
            return .ignorada
        }
        cartas[indice].estaAbierta = true

        guard let anterior = primera else {
            primera = indice
            return .primeraCarta
        }

        primera = nil
        movimientos += 1

        guard cartas[anterior].figura == cartas[indice].figura else {
            return .fallo(anterior, indice)
        }
        cartas[anterior].tienePareja = true
        cartas[indice].tienePareja = true
        return .pareja
    }

    /// Vuelve a tapar las dos cartas que no fueron pareja.
    mutating func tapar(_ una: Int, _ otra: Int) {
        cartas[una].estaAbierta = false
        cartas[otra].estaAbierta = false
    }
}
