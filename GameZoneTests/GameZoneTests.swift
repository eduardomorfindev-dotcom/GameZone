//
//  GameZoneTests.swift
//  GameZoneTests
//
//  Created by Pedro on 23/12/26.
//

import Foundation
import Testing

@testable import GameZone

/// Revisan las reglas de los modelos. Se corren con Cmd + U.
@MainActor
struct GameZoneTests {

    @Test func validaElUsuario() {
        #expect(ValidadorCuenta.errorDeUsuario("eduardo") == nil)
        #expect(ValidadorCuenta.errorDeUsuario("eduardo@correo.com") == nil)
        #expect(ValidadorCuenta.errorDeUsuario("") != nil)
        #expect(ValidadorCuenta.errorDeUsuario("ed") != nil)
        #expect(ValidadorCuenta.errorDeUsuario("eduardo@") != nil)
    }

    @Test func validaLaContrasena() {
        #expect(ValidadorCuenta.errorDeContrasena("gamer123") == nil)
        #expect(ValidadorCuenta.errorDeContrasena("12345") != nil)
        #expect(ValidadorCuenta.errorDeConfirmacion("uno", contrasena: "dos") != nil)
    }

    @Test func cadaTriviaTieneDiezPreguntasBienHechas() {
        for categoria in Categoria.allCases {
            let preguntas = BancoDePreguntas.preguntas(de: categoria)
            #expect(preguntas.count == 10)
            for pregunta in preguntas {
                #expect(Set(pregunta.opciones).count == 4)
                #expect(pregunta.opciones.contains(pregunta.correcta))
            }
        }
    }

    @Test func triviaPerfectaDaCienPuntos() {
        var partida = PartidaTrivia(categoria: .videojuegos)
        repeat {
            let acerto = partida.responder(partida.preguntaActual.correcta)
            #expect(acerto)
        } while partida.avanzar()
        #expect(partida.resultado.puntos == 100)
    }

    @Test func memoramaSinErroresDaCienPuntos() {
        var partida = PartidaMemorama()
        for figura in PartidaMemorama.figuras {
            for indice in partida.cartas.indices where partida.cartas[indice].figura == figura {
                _ = partida.voltear(indice)
            }
        }
        #expect(partida.terminada)
        #expect(partida.resultado.puntos == 100)
    }

    @Test func adivinaNumeroDaPistas() {
        var partida = PartidaNumero(secreto: 50)
        let respuestas = ["hola", "20", "80", "50"].map { partida.intentar($0) }
        #expect(respuestas == [.noValido, .esMayor, .esMenor, .correcto])
        #expect(partida.resultado.puntos == 80)
    }

    @Test func repetirUnNumeroNoGastaIntentos() {
        var partida = PartidaNumero(secreto: 50)
        #expect(partida.intentar("5") == .esMayor)
        #expect(partida.intentar("5") == .repetido)
        #expect(partida.intentosRestantes == 9)
    }

    @Test func buscaSinImportarAcentos() {
        let encontrados = Catalogo.buscar("programacion", filtro: .todos, favoritos: [])
        #expect(encontrados.count == 1)
        #expect(Catalogo.buscar("", filtro: .favoritos, favoritos: ["memorama"]).count == 1)
    }

    @Test func guardaFavoritosYRecords() throws {
        let nombre = "pruebas-gamezone"
        let memoria = try #require(UserDefaults(suiteName: nombre))
        memoria.removePersistentDomain(forName: nombre)
        let progreso = Progreso(usuario: "prueba", memoria: memoria)

        progreso.cambiarFavorito("memorama")
        #expect(progreso.favoritos == ["memorama"])
        #expect(progreso.guardarPartida(juegoID: "memorama", puntos: 80))
        #expect(!progreso.guardarPartida(juegoID: "memorama", puntos: 60))
        #expect(progreso.record(de: "memorama") == 80)
        #expect(progreso.historial.count == 2)
        memoria.removePersistentDomain(forName: nombre)
    }
}
