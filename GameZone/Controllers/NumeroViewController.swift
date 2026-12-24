//
//  NumeroViewController.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

/// Conecta las reglas de "Adivina el número" con su pantalla.
final class NumeroViewController: JuegoViewController {

    private var partida = PartidaNumero()
    private let vista = NumeroView()

    override func loadView() {
        view = vista
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        vista.alProbar = { [weak self] texto in self?.probar(texto) }
        mostrarIntentos()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        vista.abrirTeclado()
    }

    private func probar(_ texto: String) {
        let respuesta = partida.intentar(texto)
        let ultimo = partida.intentos.last ?? 0

        switch respuesta {
        case .noValido:
            vista.mostrarError("Escribe un número del 1 al 100")
        case .repetido:
            vista.mostrarError("Ya probaste ese número")
        case .esMayor:
            vista.mostrarPista("Es mayor que \(ultimo)")
        case .esMenor:
            vista.mostrarPista("Es menor que \(ultimo)")
        case .correcto:
            UINotificationFeedbackGenerator().notificationOccurred(.success)
            alTerminar?(partida.resultado)
        case .sinIntentos:
            UINotificationFeedbackGenerator().notificationOccurred(.error)
            alTerminar?(partida.resultado)
        }
        mostrarIntentos()
    }

    private func mostrarIntentos() {
        let anteriores = partida.intentos.map(String.init).joined(separator: ", ")
        vista.mostrarIntentos(
            restantes: "Te quedan \(partida.intentosRestantes) intentos",
            anteriores: anteriores.isEmpty ? " " : "Ya probaste: \(anteriores)"
        )
    }
}
