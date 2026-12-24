//
//  PartidaNumero.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import Foundation

/// Reglas de "Adivina el número".
struct PartidaNumero {

    enum Respuesta {
        case noValido
        case repetido
        case esMayor
        case esMenor
        case correcto
        case sinIntentos
    }

    static let maximoIntentos = 10
    static let rango = 1...100

    let secreto: Int
    private(set) var intentos: [Int] = []
    private(set) var adivino = false

    init(secreto: Int = Int.random(in: PartidaNumero.rango)) {
        self.secreto = secreto
    }

    var intentosRestantes: Int { Self.maximoIntentos - intentos.count }

    var resultado: ResultadoDeJuego {
        guard adivino else {
            return ResultadoDeJuego(puntos: 0, detalle: "El número secreto era \(secreto)")
        }
        let palabra = intentos.count == 1 ? "intento" : "intentos"
        return ResultadoDeJuego(
            puntos: 100 - (intentos.count - 1) * 10,
            detalle: "Adivinaste el \(secreto) en \(intentos.count) \(palabra)"
        )
    }

    /// Un número que no es válido o que ya se probó no gasta intentos.
    mutating func intentar(_ texto: String) -> Respuesta {
        let limpio = texto.trimmingCharacters(in: .whitespaces)
        guard let numero = Int(limpio), Self.rango.contains(numero) else {
            return .noValido
        }
        guard !intentos.contains(numero) else {
            return .repetido
        }

        intentos.append(numero)
        if numero == secreto {
            adivino = true
            return .correcto
        }
        if intentosRestantes == 0 {
            return .sinIntentos
        }
        return secreto > numero ? .esMayor : .esMenor
    }
}
