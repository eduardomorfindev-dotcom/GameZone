//
//  Etiquetas.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

/// Texto que crece hacia abajo cuando no cabe en su ancho.
final class Etiqueta: UILabel {

    override func layoutSubviews() {
        super.layoutSubviews()
        if numberOfLines != 1 && preferredMaxLayoutWidth != bounds.width {
            preferredMaxLayoutWidth = bounds.width
        }
    }
}

extension UILabel {

    /// Crea un texto centrado con el estilo de la app.
    static func crear(
        _ texto: String = "",
        tamano: CGFloat,
        peso: UIFont.Weight = .regular,
        color: UIColor = Tema.texto,
        renglones: Int = 0
    ) -> UILabel {
        let label = Etiqueta()
        label.text = texto
        label.font = .systemFont(ofSize: tamano, weight: peso)
        label.textColor = color
        label.textAlignment = .center
        label.numberOfLines = renglones
        return label
    }
}

extension UIButton {

    /// Crea un botón de solo texto, como "Regístrate".
    static func enlace(_ texto: String, tamano: CGFloat = 16, color: UIColor = Tema.cian) -> UIButton {
        var estilo = UIButton.Configuration.plain()
        estilo.attributedTitle = .negrita(texto, tamano: tamano)
        estilo.titleLineBreakMode = .byTruncatingTail
        estilo.baseForegroundColor = color
        estilo.contentInsets = .zero

        let boton = UIButton(configuration: estilo)
        boton.heightAnchor.constraint(equalToConstant: 44).isActive = true
        return boton
    }
}

extension AttributedString {

    static func negrita(_ texto: String, tamano: CGFloat) -> AttributedString {
        AttributedString(
            texto,
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: tamano, weight: .semibold)
            ])
        )
    }
}
