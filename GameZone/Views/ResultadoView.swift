//
//  ResultadoView.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

final class ResultadoView: PantallaView {

    var alRepetir: (() -> Void)?
    var alSalir: (() -> Void)?

    private let mensajeLabel = UILabel.crear(tamano: 30, peso: .bold)
    private let puntosLabel = UILabel.crear(tamano: 64, peso: .black, color: Tema.cian)
    private let detalleLabel = UILabel.crear(tamano: 17, color: Tema.textoSuave)
    private let recordLabel = UILabel.crear("¡Nuevo récord!", tamano: 18, peso: .bold, color: Tema.acierto)

    override init() {
        super.init()
        let repetirButton = BotonDegradado(titulo: "Jugar otra vez")
        repetirButton.addTarget(self, action: #selector(repetirTocado), for: .touchUpInside)
        let salirButton = UIButton.enlace("Regresar al juego")
        salirButton.addTarget(self, action: #selector(salirTocado), for: .touchUpInside)

        let tarjeta = crearTarjeta(con: [
            puntosLabel,
            UILabel.crear("puntos", tamano: 16, peso: .semibold, color: Tema.textoSuave),
            detalleLabel,
            recordLabel
        ], espacio: 8)
        for vista in [mensajeLabel, tarjeta, repetirButton, salirButton] {
            contenido.addArrangedSubview(vista)
        }
        contenido.setCustomSpacing(28, after: mensajeLabel)
        contenido.setCustomSpacing(28, after: tarjeta)
    }

    required init?(coder: NSCoder) {
        fatalError("Esta vista se crea por código")
    }

    func mostrar(mensaje: String, puntos: Int, detalle: String, esRecord: Bool) {
        mensajeLabel.text = mensaje
        puntosLabel.text = "\(puntos)"
        detalleLabel.text = detalle
        recordLabel.isHidden = !esRecord
    }

    @objc private func repetirTocado() {
        alRepetir?()
    }

    @objc private func salirTocado() {
        alSalir?()
    }
}
