//
//  Pregunta.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import Foundation

struct Pregunta {
    let texto: String
    let correcta: String
    let opciones: [String]

    init(_ texto: String, correcta: String, incorrectas: [String]) {
        self.texto = texto
        self.correcta = correcta
        // Se revuelven para que la correcta no salga siempre en el mismo lugar
        self.opciones = ([correcta] + incorrectas).shuffled()
    }
}
