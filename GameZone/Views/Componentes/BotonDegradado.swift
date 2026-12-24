//
//  BotonDegradado.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

/// Botón principal con degradado y rueda de carga.
final class BotonDegradado: UIButton {

    override class var layerClass: AnyClass { CAGradientLayer.self }

    private let rueda = UIActivityIndicatorView(style: .medium)

    var titulo: String {
        didSet { setTitle(titulo, for: .normal) }
    }

    /// Con true muestra la rueda de carga y no deja tocar otra vez.
    var cargando = false {
        didSet {
            isUserInteractionEnabled = !cargando
            setTitle(cargando ? "" : titulo, for: .normal)
            accessibilityLabel = cargando ? "Cargando" : titulo
            if cargando {
                rueda.startAnimating()
            } else {
                rueda.stopAnimating()
            }
        }
    }

    override var isHighlighted: Bool {
        didSet {
            UIView.animate(withDuration: 0.15) {
                self.transform = self.isHighlighted
                    ? CGAffineTransform(scaleX: 0.97, y: 0.97)
                    : .identity
                self.alpha = self.isHighlighted ? 0.85 : 1
            }
        }
    }

    init(titulo: String) {
        self.titulo = titulo
        super.init(frame: .zero)

        if let degradado = layer as? CAGradientLayer {
            degradado.colors = [Tema.cian.cgColor, Tema.violeta.cgColor]
            degradado.startPoint = CGPoint(x: 0, y: 0.5)
            degradado.endPoint = CGPoint(x: 1, y: 0.5)
        }
        layer.cornerRadius = 16
        layer.cornerCurve = .continuous
        layer.shadowColor = Tema.violeta.cgColor
        layer.shadowOpacity = 0.5
        layer.shadowRadius = 14
        layer.shadowOffset = CGSize(width: 0, height: 6)

        setTitle(titulo, for: .normal)
        setTitleColor(Tema.fondoAbajo, for: .normal)
        titleLabel?.font = .systemFont(ofSize: 17, weight: .bold)

        // Efecto al pasar el puntero, para iPad con mouse o trackpad
        isPointerInteractionEnabled = true

        rueda.color = Tema.fondoAbajo
        rueda.translatesAutoresizingMaskIntoConstraints = false
        addSubview(rueda)

        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: 54),
            rueda.centerXAnchor.constraint(equalTo: centerXAnchor),
            rueda.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("Esta vista se crea por código")
    }
}
