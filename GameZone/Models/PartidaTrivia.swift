//
//  PartidaTrivia.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import Foundation

/// Reglas de la trivia: en qué pregunta vas y cuántas acertaste.
struct PartidaTrivia {

    static let segundosPorPregunta = 20

    let preguntas: [Pregunta]
    private(set) var indice = 0
    private(set) var aciertos = 0

    init(categoria: Categoria) {
        preguntas = BancoDePreguntas.preguntas(de: categoria).shuffled()
    }

    var preguntaActual: Pregunta { preguntas[indice] }
    var numero: Int { indice + 1 }
    var total: Int { preguntas.count }
    var esUltima: Bool { numero == total }
    var avance: Float { Float(numero) / Float(total) }

    var resultado: ResultadoDeJuego {
        ResultadoDeJuego(
            puntos: aciertos * 100 / total,
            detalle: "Acertaste \(aciertos) de \(total) preguntas"
        )
    }

    /// Con nil cuenta como error, por ejemplo cuando se acaba el tiempo.
    mutating func responder(_ opcion: String?) -> Bool {
        let acerto = opcion == preguntaActual.correcta
        if acerto {
            aciertos += 1
        }
        return acerto
    }

    /// Pasa a la siguiente pregunta. Regresa false si ya no hay más.
    mutating func avanzar() -> Bool {
        guard !esUltima else { return false }
        indice += 1
        return true
    }
}
