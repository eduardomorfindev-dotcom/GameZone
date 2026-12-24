//
//  CartaButton.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

/// Una carta del memorama.
final class CartaButton: UIButton {

    init() {
        super.init(frame: .zero)
        layer.cornerRadius = 14
        layer.cornerCurve = .continuous
        layer.borderWidth = 1.2
        tintColor = Tema.cian
        heightAnchor.constraint(equalTo: widthAnchor, multiplier: 1.15).isActive = true
        mostrarTapada()
    }

    required init?(coder: NSCoder) {
        fatalError("Esta vista se crea por código")
    }

    func mostrarTapada() {
        dibujar(icono: "questionmark", color: Tema.textoSuave, fondo: Tema.relleno, borde: Tema.borde)
        accessibilityLabel = "Carta tapada"
    }

    func mostrarFigura(_ figura: String, conPareja: Bool) {
        let color = conPareja ? Tema.acierto : Tema.cian
        dibujar(icono: figura, color: color, fondo: color.withAlphaComponent(0.16), borde: color)
        accessibilityLabel = conPareja ? "Pareja encontrada, \(figura)" : figura
    }

    private func dibujar(icono: String, color: UIColor, fondo: UIColor, borde: UIColor) {
        let tamano = UIImage.SymbolConfiguration(pointSize: 26, weight: .semibold)
        setImage(UIImage(systemName: icono, withConfiguration: tamano), for: .normal)
        tintColor = color
        backgroundColor = fondo
        layer.borderColor = borde.cgColor
    }
}
