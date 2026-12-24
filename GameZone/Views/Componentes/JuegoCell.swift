//
//  JuegoCell.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

/// Renglón de un juego en el catálogo.
final class JuegoCell: UITableViewCell {

    static let identificador = "JuegoCell"

    var alTocarFavorito: (() -> Void)?

    private let caja = UIView()
    private let iconoView = UIImageView()
    private let nombreLabel = UILabel.crear(tamano: 17, peso: .semibold)
    private let detalleLabel = UILabel.crear(tamano: 14, color: Tema.textoSuave)
    private let favoritoButton = UIButton(type: .system)

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        backgroundColor = .clear
        selectionStyle = .none

        caja.backgroundColor = Tema.relleno
        caja.layer.cornerRadius = 20
        caja.layer.cornerCurve = .continuous
        caja.layer.borderWidth = 1.2
        caja.layer.borderColor = Tema.borde.cgColor

        iconoView.tintColor = Tema.cian
        iconoView.contentMode = .scaleAspectFit
        nombreLabel.textAlignment = .natural
        detalleLabel.textAlignment = .natural
        favoritoButton.addTarget(self, action: #selector(favoritoTocado), for: .touchUpInside)

        acomodar()
    }

    required init?(coder: NSCoder) {
        fatalError("Esta vista se crea por código")
    }

    private func acomodar() {
        let textos = UIStackView(arrangedSubviews: [nombreLabel, detalleLabel])
        textos.axis = .vertical
        textos.spacing = 4

        let fila = UIStackView(arrangedSubviews: [iconoView, textos, favoritoButton])
        fila.spacing = 14
        fila.alignment = .center

        caja.translatesAutoresizingMaskIntoConstraints = false
        fila.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(caja)
        caja.addSubview(fila)

        NSLayoutConstraint.activate([
            caja.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 6),
            caja.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -6),
            caja.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            caja.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),

            fila.topAnchor.constraint(equalTo: caja.topAnchor, constant: 16),
            fila.bottomAnchor.constraint(equalTo: caja.bottomAnchor, constant: -16),
            fila.leadingAnchor.constraint(equalTo: caja.leadingAnchor, constant: 18),
            fila.trailingAnchor.constraint(equalTo: caja.trailingAnchor, constant: -8),

            iconoView.widthAnchor.constraint(equalToConstant: 34),
            iconoView.heightAnchor.constraint(equalToConstant: 34),
            favoritoButton.widthAnchor.constraint(equalToConstant: 44),
            favoritoButton.heightAnchor.constraint(equalToConstant: 44)
        ])
    }

    func mostrar(nombre: String, detalle: String, icono: String, esFavorito: Bool) {
        nombreLabel.text = nombre
        detalleLabel.text = detalle
        iconoView.image = UIImage(systemName: icono)
        favoritoButton.setImage(UIImage(systemName: esFavorito ? "heart.fill" : "heart"), for: .normal)
        favoritoButton.tintColor = esFavorito ? Tema.error : Tema.textoSuave
        favoritoButton.accessibilityLabel = esFavorito ? "Quitar de favoritos" : "Agregar a favoritos"
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        alTocarFavorito = nil
    }

    override func setHighlighted(_ highlighted: Bool, animated: Bool) {
        super.setHighlighted(highlighted, animated: animated)
        caja.alpha = highlighted ? 0.6 : 1
    }

    @objc private func favoritoTocado() {
        alTocarFavorito?()
    }
}
