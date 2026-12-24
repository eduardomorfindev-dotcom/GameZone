//
//  TriviaViewController.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

/// Conecta las reglas de la trivia con su pantalla y lleva el reloj.
final class TriviaViewController: JuegoViewController {

    private let vista = TriviaView()
    private var partida: PartidaTrivia
    /// Hora en que se acaba el tiempo. Así el reloj avanza aunque se salga de la app.
    private var limite = Date()
    private var reloj: Timer?
    private var yaRespondio = false

    init(categoria: Categoria) {
        partida = PartidaTrivia(categoria: categoria)
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("Esta pantalla se crea por código")
    }

    override func loadView() {
        view = vista
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        vista.alResponder = { [weak self] opcion in self?.responder(opcion) }
        vista.alContinuar = { [weak self] in self?.continuar() }
        mostrarPregunta()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        iniciarReloj()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        detenerReloj()
    }

    // MARK: - Juego

    private func mostrarPregunta() {
        yaRespondio = false
        limite = Date().addingTimeInterval(Double(PartidaTrivia.segundosPorPregunta))
        mostrarTiempo()
        vista.mostrarPregunta(
            partida.preguntaActual.texto,
            opciones: partida.preguntaActual.opciones,
            avance: "Pregunta \(partida.numero) de \(partida.total)",
            progreso: partida.avance
        )
    }

    /// Con nil quiere decir que se acabó el tiempo.
    private func responder(_ opcion: String?) {
        guard !yaRespondio else { return }
        yaRespondio = true
        detenerReloj()

        let acerto = partida.responder(opcion)
        let mensaje: String
        if acerto {
            mensaje = "¡Correcto!"
        } else if opcion == nil {
            mensaje = "Se acabó el tiempo. La correcta está en verde"
        } else {
            mensaje = "Casi. La correcta está en verde"
        }

        vista.mostrarRespuesta(
            correcta: partida.preguntaActual.correcta,
            elegida: opcion,
            mensaje: mensaje,
            textoBoton: partida.esUltima ? "Ver resultado" : "Siguiente"
        )
        UINotificationFeedbackGenerator().notificationOccurred(acerto ? .success : .error)
    }

    private func continuar() {
        guard yaRespondio else { return }
        if partida.avanzar() {
            mostrarPregunta()
            iniciarReloj()
        } else {
            alTerminar?(partida.resultado)
        }
    }

    // MARK: - Reloj

    private func iniciarReloj() {
        detenerReloj()
        guard !yaRespondio else { return }
        reloj = Timer.scheduledTimer(
            timeInterval: 1,
            target: self,
            selector: #selector(pasoUnSegundo),
            userInfo: nil,
            repeats: true
        )
    }

    private func detenerReloj() {
        reloj?.invalidate()
        reloj = nil
    }

    @objc private func pasoUnSegundo() {
        mostrarTiempo()
        if segundosRestantes == 0 {
            responder(nil)
        }
    }

    private var segundosRestantes: Int {
        max(0, Int(limite.timeIntervalSinceNow.rounded(.up)))
    }

    private func mostrarTiempo() {
        let segundos = segundosRestantes
        vista.mostrarTiempo(segundos, urgente: segundos <= 5)
    }
}
