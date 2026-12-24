//
//  Catalogo.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import Foundation

/// Todos los juegos de la app y las reglas para buscarlos.
enum Catalogo {

    enum Filtro: Int, CaseIterable {
        case todos
        case trivia
        case memoria
        case logica
        case favoritos

        var nombre: String {
            switch self {
            case .todos: return "Todos"
            case .trivia: return "Trivia"
            case .memoria: return "Memoria"
            case .logica: return "Lógica"
            case .favoritos: return "Favoritos"
            }
        }
    }

    static let juegos: [Juego] = trivias + [
        Juego(
            id: "memorama",
            nombre: "Memorama",
            genero: .memoria,
            icono: "square.grid.2x2.fill",
            descripcion: "Encuentra las 8 parejas escondidas.",
            instrucciones: "Voltea dos cartas. Si son iguales, se quedan abiertas. Con menos movimientos ganas más puntos.",
            tipo: .memorama
        ),
        Juego(
            id: "adivina-numero",
            nombre: "Adivina el número",
            genero: .logica,
            icono: "number.circle.fill",
            descripcion: "Hay un número secreto del 1 al 100.",
            instrucciones: "Tienes 10 intentos. En cada uno te decimos si el secreto es mayor o menor. Con menos intentos ganas más puntos.",
            tipo: .adivinaNumero
        )
    ]

    static func juego(id: String) -> Juego? {
        juegos.first { $0.id == id }
    }

    /// La búsqueda no distingue mayúsculas ni acentos.
    static func buscar(_ texto: String, filtro: Filtro, favoritos: Set<String>) -> [Juego] {
        let limpio = texto.trimmingCharacters(in: .whitespacesAndNewlines)
        return juegos.filter { juego in
            cumple(juego, filtro: filtro, favoritos: favoritos)
                && (limpio.isEmpty || juego.nombre.localizedStandardContains(limpio))
        }
    }

    private static func cumple(_ juego: Juego, filtro: Filtro, favoritos: Set<String>) -> Bool {
        switch filtro {
        case .todos: return true
        case .trivia: return juego.genero == .trivia
        case .memoria: return juego.genero == .memoria
        case .logica: return juego.genero == .logica
        case .favoritos: return favoritos.contains(juego.id)
        }
    }

    private static var trivias: [Juego] {
        Categoria.allCases.map { categoria in
            Juego(
                id: "trivia-\(categoria.rawValue)",
                nombre: "Trivia: \(categoria.nombre)",
                genero: .trivia,
                icono: categoria.icono,
                descripcion: "10 preguntas de \(categoria.nombre.lowercased()).",
                instrucciones: "Tienes 20 segundos para cada pregunta. Cada acierto vale 10 puntos.",
                tipo: .trivia(categoria)
            )
        }
    }
}
