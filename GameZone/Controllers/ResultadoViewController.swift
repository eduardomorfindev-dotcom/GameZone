//
//  ResultadoViewController.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

/// Muestra los puntos de la partida que acaba de terminar.
final class ResultadoViewController: UIViewController {

    var alRepetir: (() -> Void)?

    private let resultado: ResultadoDeJuego
    private let esRecord: Bool
    private let vista = ResultadoView()

    init(resultado: ResultadoDeJuego, esRecord: Bool) {
        self.resultado = resultado
        self.esRecord = esRecord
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
        navigationItem.hidesBackButton = true
        vista.mostrar(
            mensaje: mensaje,
            puntos: resultado.puntos,
            detalle: resultado.detalle,
            esRecord: esRecord
        )
        vista.alRepetir = { [weak self] in self?.alRepetir?() }
        vista.alSalir = { [weak self] in
            self?.navigationController?.popViewController(animated: true)
        }
    }

    private var mensaje: String {
        switch resultado.puntos {
        case 100...: return "¡Perfecto!"
        case 70...: return "¡Muy bien!"
        case 40...: return "¡Buen intento!"
        default: return "¡Sigue practicando!"
        }
    }
}
