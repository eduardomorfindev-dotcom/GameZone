//
//  FondoNeon.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

/// Fondo oscuro con luces violeta y cian.
final class FondoNeon: UIView {

    private let base = CAGradientLayer()
    private let luzVioleta = CAGradientLayer()
    private let luzCian = CAGradientLayer()

    override init(frame: CGRect) {
        super.init(frame: frame)

        base.colors = [Tema.fondoArriba.cgColor, Tema.fondoAbajo.cgColor]
        layer.addSublayer(base)

        agregarLuz(luzVioleta, color: Tema.violeta, intensidad: 0.50)
        agregarLuz(luzCian, color: Tema.cian, intensidad: 0.32)
    }

    required init?(coder: NSCoder) {
        fatalError("Esta vista se crea por código")
    }

    private func agregarLuz(_ luz: CAGradientLayer, color: UIColor, intensidad: CGFloat) {
        luz.type = .radial
        luz.colors = [
            color.withAlphaComponent(intensidad).cgColor,
            color.withAlphaComponent(0).cgColor
        ]
        luz.startPoint = CGPoint(x: 0.5, y: 0.5)
        luz.endPoint = CGPoint(x: 1, y: 1)
        layer.addSublayer(luz)
    }

    override func layoutSubviews() {
        super.layoutSubviews()

        let lado = min(bounds.width, bounds.height) * 1.2

        CATransaction.begin()
        CATransaction.setDisableActions(true)
        base.frame = bounds
        luzVioleta.frame = CGRect(x: -lado * 0.45, y: -lado * 0.25, width: lado, height: lado)
        luzCian.frame = CGRect(
            x: bounds.width - lado * 0.55,
            y: bounds.height - lado * 0.70,
            width: lado,
            height: lado
        )
        CATransaction.commit()
    }
}
