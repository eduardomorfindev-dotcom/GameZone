//
//  MemoramaViewController.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

/// Conecta las reglas del memorama con su pantalla.
final class MemoramaViewController: JuegoViewController {

    private var partida = PartidaMemorama()
    private lazy var vista = MemoramaView(cantidad: partida.cartas.count)
    private var esperando = false
    private var cierre: Task<Void, Never>?

    override func loadView() {
        view = vista
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        vista.alTocarCarta = { [weak self] indice in self?.voltear(indice) }
        mostrarAvance()
    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        cierre?.cancel()
    }

    private func voltear(_ indice: Int) {
        // Mientras se ven dos cartas diferentes no se puede tocar otra
        guard !esperando else { return }

        switch partida.voltear(indice) {
        case .ignorada:
            return
        case .primeraCarta:
            mostrarCarta(indice)
        case .pareja:
            let figura = partida.cartas[indice].figura
            for posicion in partida.cartas.indices where partida.cartas[posicion].figura == figura {
                mostrarCarta(posicion)
            }
            UINotificationFeedbackGenerator().notificationOccurred(.success)
        case .fallo(let una, let otra):
            mostrarCarta(indice)
            taparDespues(una, otra)
        }

        mostrarAvance()
        if partida.terminada {
            terminar()
        }
    }

    private func mostrarCarta(_ indice: Int) {
        let carta = partida.cartas[indice]
        vista.mostrarCarta(indice, figura: carta.figura, conPareja: carta.tienePareja)
    }

    private func taparDespues(_ una: Int, _ otra: Int) {
        esperando = true
        Task {
            try? await Task.sleep(nanoseconds: 900_000_000)
            partida.tapar(una, otra)
            vista.taparCarta(una)
            vista.taparCarta(otra)
            esperando = false
        }
    }

    private func terminar() {
        esperando = true
        // La partida ya terminó: no se puede salir mientras se abre el resultado
        navigationItem.leftBarButtonItem?.isEnabled = false
        cierre = Task {
            // Deja ver la última pareja antes de cambiar de pantalla
            try? await Task.sleep(nanoseconds: 800_000_000)
            guard !Task.isCancelled else { return }
            alTerminar?(partida.resultado)
        }
    }

    private func mostrarAvance() {
        vista.mostrarAvance(
            movimientos: "Movimientos: \(partida.movimientos)",
            parejas: "Parejas: \(partida.parejasEncontradas) de \(partida.parejasTotales)"
        )
    }
}
