//
//  NumeroView.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

final class NumeroView: PantallaView {

    var alProbar: ((String) -> Void)?

    private let pistaLabel = UILabel.crear("Escribe un número del 1 al 100", tamano: 24, peso: .bold)
    private let restantesLabel = UILabel.crear(tamano: 16, peso: .semibold, color: Tema.cian)
    private let numeroCampo = CampoLogin(placeholder: "Tu número", icono: "number")
    private let probarButton = BotonDegradado(titulo: "Probar")
    private let intentosLabel = UILabel.crear(tamano: 16, color: Tema.textoSuave)

    override init() {
        super.init()
        numeroCampo.textField.keyboardType = .numberPad
        numeroCampo.textField.addTarget(self, action: #selector(textoCambio), for: .editingChanged)
        probarButton.addTarget(self, action: #selector(probarTocado), for: .touchUpInside)

        let tarjeta = crearTarjeta(con: [numeroCampo, probarButton])
        for vista in [pistaLabel, restantesLabel, tarjeta, intentosLabel] {
            contenido.addArrangedSubview(vista)
        }
        contenido.setCustomSpacing(8, after: pistaLabel)
        contenido.setCustomSpacing(24, after: restantesLabel)
    }

    required init?(coder: NSCoder) {
        fatalError("Esta vista se crea por código")
    }

    func mostrarPista(_ texto: String) {
        pistaLabel.text = texto
        numeroCampo.mostrarError(nil)
        numeroCampo.textField.text = ""
        UIAccessibility.post(notification: .announcement, argument: texto)
    }

    func mostrarError(_ mensaje: String) {
        numeroCampo.mostrarError(mensaje)
    }

    func mostrarIntentos(restantes: String, anteriores: String) {
        restantesLabel.text = restantes
        intentosLabel.text = anteriores
    }

    func abrirTeclado() {
        numeroCampo.textField.becomeFirstResponder()
    }

    @objc private func textoCambio() {
        numeroCampo.mostrarError(nil)
    }

    @objc private func probarTocado() {
        alProbar?(numeroCampo.textField.text ?? "")
    }
}
