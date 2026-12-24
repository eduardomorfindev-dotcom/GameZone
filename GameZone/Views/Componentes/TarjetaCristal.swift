//
//  TarjetaCristal.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

/// Tarjeta de vidrio con borde luminoso.
final class TarjetaCristal: UIView {

    /// Aquí se agregan los elementos que van dentro de la tarjeta.
    var contenido: UIView { desenfoque.contentView }

    private let radio: CGFloat = 28
    private let desenfoque = UIVisualEffectView(
        effect: UIBlurEffect(style: .systemUltraThinMaterialDark)
    )
    private let bordeLuminoso = CAGradientLayer()
    private let formaDelBorde = CAShapeLayer()

    override init(frame: CGRect) {
        super.init(frame: frame)

        desenfoque.layer.cornerRadius = radio
        desenfoque.layer.cornerCurve = .continuous
        desenfoque.clipsToBounds = true
        desenfoque.translatesAutoresizingMaskIntoConstraints = false
        addSubview(desenfoque)

        NSLayoutConstraint.activate([
            desenfoque.topAnchor.constraint(equalTo: topAnchor),
            desenfoque.leadingAnchor.constraint(equalTo: leadingAnchor),
            desenfoque.trailingAnchor.constraint(equalTo: trailingAnchor),
            desenfoque.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])

        // Borde que se ilumina en dos esquinas
        bordeLuminoso.colors = [
            Tema.cian.withAlphaComponent(0.75).cgColor,
            UIColor(white: 1, alpha: 0.12).cgColor,
            Tema.violeta.withAlphaComponent(0.75).cgColor
        ]
        bordeLuminoso.startPoint = CGPoint(x: 0, y: 0)
        bordeLuminoso.endPoint = CGPoint(x: 1, y: 1)
        formaDelBorde.lineWidth = 1.2
        formaDelBorde.fillColor = UIColor.clear.cgColor
        formaDelBorde.strokeColor = UIColor.black.cgColor
        bordeLuminoso.mask = formaDelBorde
        layer.addSublayer(bordeLuminoso)
    }

    required init?(coder: NSCoder) {
        fatalError("Esta vista se crea por código")
    }

    override func layoutSubviews() {
        super.layoutSubviews()

        CATransaction.begin()
        CATransaction.setDisableActions(true)
        bordeLuminoso.frame = bounds
        formaDelBorde.frame = bounds
        formaDelBorde.path = UIBezierPath(
            roundedRect: bounds.insetBy(dx: 0.6, dy: 0.6),
            cornerRadius: radio
        ).cgPath
        CATransaction.commit()
    }
}
