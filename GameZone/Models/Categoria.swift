//
//  Categoria.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import Foundation

/// Temas que se pueden jugar.
enum Categoria: String, CaseIterable {
    case videojuegos
    case programacion
    case cultura
    case refrigeracion

    var nombre: String {
        switch self {
        case .videojuegos: return "Videojuegos"
        case .programacion: return "Programación"
        case .cultura: return "Cultura general"
        case .refrigeracion: return "Refrigeración"
        }
    }

    var icono: String {
        switch self {
        case .videojuegos: return "gamecontroller.fill"
        case .programacion: return "chevron.left.forwardslash.chevron.right"
        case .cultura: return "globe.americas.fill"
        case .refrigeracion: return "snowflake"
        }
    }
}
