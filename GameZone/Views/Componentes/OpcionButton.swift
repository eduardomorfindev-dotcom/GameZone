//
//  OpcionButton.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

/// Botón de respuesta de la trivia. Cambia de color al contestar.
final class OpcionButton: UIButton {

    enum Estado {
        case normal
        case correcta
        case incorrecta
        case apagada
    }

    let texto: String

    init(texto: String) {
        self.texto = texto
        super.init(frame: .zero)

        var estilo = UIButton.Configuration.plain()
        estilo.attributedTitle = .negrita(texto, tamano: 17)
        estilo.titleAlignment = .leading
        estilo.titleLineBreakMode = .byWordWrapping
        estilo.imagePlacement = .trailing
        estilo.imagePadding = 10
        estilo.cornerStyle = .fixed
        estilo.background.cornerRadius = 16
        estilo.background.strokeWidth = 1.2
        estilo.contentInsets = NSDirectionalEdgeInsets(top: 14, leading: 18, bottom: 14, trailing: 18)
        configuration = estilo

        contentHorizontalAlignment = .leading
        heightAnchor.constraint(greaterThanOrEqualToConstant: 56).isActive = true
        mostrar(.normal)
    }

    required init?(coder: NSCoder) {
        fatalError("Esta vista se crea por código")
    }

    func mostrar(_ estado: Estado) {
        let color: UIColor
        var icono: String?

        switch estado {
        case .normal:
            color = Tema.borde
        case .correcta:
            color = Tema.acierto
            icono = "checkmark.circle.fill"
        case .incorrecta:
            color = Tema.error
            icono = "xmark.circle.fill"
        case .apagada:
            color = Tema.borde
        }

        let conColor = estado == .correcta || estado == .incorrecta
        configuration?.image = icono.flatMap { UIImage(systemName: $0) }
        configuration?.baseForegroundColor = conColor ? color : Tema.texto
        configuration?.background.strokeColor = color
        configuration?.background.backgroundColor = conColor
            ? color.withAlphaComponent(0.16)
            : Tema.relleno
        isUserInteractionEnabled = estado == .normal
        alpha = estado == .apagada ? 0.45 : 1
    }
}
