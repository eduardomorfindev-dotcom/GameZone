//
//  BancoDePreguntas.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import Foundation

/// Todas las preguntas del juego. Para agregar una, copia un bloque y cambia los textos.
enum BancoDePreguntas {

    static func preguntas(de categoria: Categoria) -> [Pregunta] {
        switch categoria {
        case .videojuegos: return videojuegos
        case .programacion: return programacion
        case .cultura: return cultura
        case .refrigeracion: return refrigeracion
        }
    }

    private static var videojuegos: [Pregunta] {
        [
            Pregunta(
                "¿Qué empresa creó a Mario?",
                correcta: "Nintendo",
                incorrectas: ["Sega", "Sony", "Atari"]
            ),
            Pregunta(
                "¿En qué juego construyes con bloques y te atacan los Creepers?",
                correcta: "Minecraft",
                incorrectas: ["Roblox", "Fortnite", "Terraria"]
            ),
            Pregunta(
                "¿De qué color es Sonic?",
                correcta: "Azul",
                incorrectas: ["Rojo", "Verde", "Amarillo"]
            ),
            Pregunta(
                "¿Cómo se llama la princesa de los juegos de Link?",
                correcta: "Zelda",
                incorrectas: ["Peach", "Daisy", "Samus"]
            ),
            Pregunta(
                "¿Qué empresa fabrica la PlayStation?",
                correcta: "Sony",
                incorrectas: ["Microsoft", "Nintendo", "Sega"]
            ),
            Pregunta(
                "¿En qué juego acomodas piezas que caen para completar líneas?",
                correcta: "Tetris",
                incorrectas: ["Pac-Man", "Pong", "Space Invaders"]
            ),
            Pregunta(
                "¿Quiénes persiguen a Pac-Man?",
                correcta: "Los fantasmas",
                incorrectas: ["Los zombis", "Los robots", "Los dragones"]
            ),
            Pregunta(
                "¿Qué Pokémon es el compañero de Ash?",
                correcta: "Pikachu",
                incorrectas: ["Squirtle", "Eevee", "Charmander"]
            ),
            Pregunta(
                "¿Qué empresa fabrica la Xbox?",
                correcta: "Microsoft",
                incorrectas: ["Sony", "Apple", "Nintendo"]
            ),
            Pregunta(
                "¿Qué es un NPC?",
                correcta: "Un personaje que no controla el jugador",
                incorrectas: ["Una consola portátil", "Un nivel secreto", "Un control inalámbrico"]
            )
        ]
    }

    private static var programacion: [Pregunta] {
        [
            Pregunta(
                "En Swift, ¿con qué creas un valor que no cambia?",
                correcta: "let",
                incorrectas: ["var", "func", "if"]
            ),
            Pregunta(
                "En Swift, ¿con qué creas un valor que sí puede cambiar?",
                correcta: "var",
                incorrectas: ["let", "enum", "import"]
            ),
            Pregunta(
                "¿Qué tipo de dato guarda verdadero o falso?",
                correcta: "Bool",
                incorrectas: ["Int", "String", "Double"]
            ),
            Pregunta(
                "¿Qué significa nil en Swift?",
                correcta: "Que no hay ningún valor",
                incorrectas: ["Que el valor es cero", "Que hay un error", "Que el texto es largo"]
            ),
            Pregunta(
                "¿Qué comando de Git guarda tus cambios en tu computadora?",
                correcta: "git commit",
                incorrectas: ["git push", "git status", "git clone"]
            ),
            Pregunta(
                "¿Qué comando de Git sube tus commits a GitHub?",
                correcta: "git push",
                incorrectas: ["git add", "git log", "git commit"]
            ),
            Pregunta(
                "¿Qué elemento de UIKit muestra un texto?",
                correcta: "UILabel",
                incorrectas: ["UIButton", "UIImageView", "UISwitch"]
            ),
            Pregunta(
                "¿Para qué sirve un ciclo for?",
                correcta: "Para repetir instrucciones",
                incorrectas: ["Para guardar un texto", "Para cerrar la app", "Para crear una clase"]
            ),
            Pregunta(
                "En MVC, ¿qué significa la C?",
                correcta: "Controlador",
                incorrectas: ["Código", "Clase", "Consola"]
            ),
            Pregunta(
                "¿Qué tipo de dato usas para un número entero?",
                correcta: "Int",
                incorrectas: ["String", "Bool", "Double"]
            )
        ]
    }

    private static var cultura: [Pregunta] {
        [
            Pregunta(
                "¿Cuál es el planeta más grande del sistema solar?",
                correcta: "Júpiter",
                incorrectas: ["Saturno", "La Tierra", "Marte"]
            ),
            Pregunta(
                "¿Cuál es el océano más grande?",
                correcta: "Pacífico",
                incorrectas: ["Atlántico", "Índico", "Ártico"]
            ),
            Pregunta(
                "¿Cuál es la capital de Australia?",
                correcta: "Canberra",
                incorrectas: ["Sídney", "Melbourne", "Perth"]
            ),
            Pregunta(
                "¿Cuál es la capital del estado de Colima?",
                correcta: "Colima",
                incorrectas: ["Manzanillo", "Tecomán", "Villa de Álvarez"]
            ),
            Pregunta(
                "¿Quién escribió Don Quijote de la Mancha?",
                correcta: "Miguel de Cervantes",
                incorrectas: ["Octavio Paz", "Gabriel García Márquez", "Juan Rulfo"]
            ),
            Pregunta(
                "¿Cuántos huesos tiene normalmente un adulto?",
                correcta: "206",
                incorrectas: ["106", "306", "406"]
            ),
            Pregunta(
                "¿Quién pintó la Mona Lisa?",
                correcta: "Leonardo da Vinci",
                incorrectas: ["Pablo Picasso", "Diego Rivera", "Vincent van Gogh"]
            ),
            Pregunta(
                "¿Cuántos lados tiene un hexágono?",
                correcta: "6",
                incorrectas: ["5", "7", "8"]
            ),
            Pregunta(
                "¿En qué año empezó la Independencia de México?",
                correcta: "1810",
                incorrectas: ["1821", "1910", "1862"]
            ),
            Pregunta(
                "¿Cuál es el símbolo químico del oro?",
                correcta: "Au",
                incorrectas: ["Ag", "Fe", "O"]
            )
        ]
    }

    private static var refrigeracion: [Pregunta] {
        [
            Pregunta(
                "¿Qué pieza comprime el gas refrigerante?",
                correcta: "El compresor",
                incorrectas: ["El evaporador", "El termostato", "El filtro"]
            ),
            Pregunta(
                "Al enfriar, ¿qué pieza saca el calor hacia afuera?",
                correcta: "El condensador",
                incorrectas: ["El evaporador", "El control remoto", "La charola"]
            ),
            Pregunta(
                "Al enfriar, ¿qué pieza absorbe el calor del cuarto?",
                correcta: "El evaporador",
                incorrectas: ["El condensador", "El compresor", "El capacitor"]
            ),
            Pregunta(
                "¿Cuántos BTU por hora es una tonelada de refrigeración?",
                correcta: "12,000",
                incorrectas: ["6,000", "18,000", "24,000"]
            ),
            Pregunta(
                "¿Qué pieza baja la presión del refrigerante antes del evaporador?",
                correcta: "La válvula de expansión",
                incorrectas: ["El ventilador", "El capacitor", "El termostato"]
            ),
            Pregunta(
                "¿Qué hace un equipo inverter?",
                correcta: "Cambia la velocidad del compresor",
                incorrectas: ["Trabaja sin electricidad", "Trabaja sin refrigerante", "Solo echa aire caliente"]
            ),
            Pregunta(
                "¿Con qué se mide la presión del refrigerante?",
                correcta: "Con un manómetro",
                incorrectas: ["Con un termómetro", "Con una báscula", "Con un voltímetro"]
            ),
            Pregunta(
                "¿Qué se usa para sacar aire y humedad antes de cargar el gas?",
                correcta: "Una bomba de vacío",
                incorrectas: ["Una hidrolavadora", "Un soplete", "Un taladro"]
            ),
            Pregunta(
                "¿Qué es el R-410A?",
                correcta: "Un refrigerante",
                incorrectas: ["Un compresor", "Un aceite para motor", "Un control remoto"]
            ),
            Pregunta(
                "¿Qué parte debe limpiar seguido el usuario en un minisplit?",
                correcta: "Los filtros de aire",
                incorrectas: ["El compresor", "La tarjeta electrónica", "La válvula de servicio"]
            )
        ]
    }
}
