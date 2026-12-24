//
//  Juego.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import Foundation

struct Juego {

    enum Genero: String {
        case trivia = "Trivia"
        case memoria = "Memoria"
        case logica = "Lógica"
    }

    enum Tipo {
        case trivia(Categoria)
        case memorama
        case adivinaNumero
    }

    let id: String
    let nombre: String
    let genero: Genero
    let icono: String
    let descripcion: String
    let instrucciones: String
    let tipo: Tipo
}

/// Lo que entrega un juego al terminar. Los puntos van de 0 a 100.
struct ResultadoDeJuego {
    let puntos: Int
    let detalle: String
}
