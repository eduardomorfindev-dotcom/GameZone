//
//  JuegoViewController.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

/// Lo que comparten todos los juegos: el botón de salir y avisar al terminar.
class JuegoViewController: UIViewController {

    var alTerminar: ((ResultadoDeJuego) -> Void)?

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.hidesBackButton = true
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            title: "Salir",
            style: .plain,
            target: self,
            action: #selector(salirTocado)
        )
    }

    @objc private func salirTocado() {
        confirmar(
            titulo: "¿Salir de la partida?",
            mensaje: "Se pierde el avance de esta partida.",
            boton: "Salir"
        ) { [weak self] in
            self?.navigationController?.popViewController(animated: true)
        }
    }
}
