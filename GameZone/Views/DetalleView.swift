//
//  DetalleView.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

final class DetalleView: PantallaView {

    var alJugar: (() -> Void)?
    var alCambiarFavorito: (() -> Void)?

    private let iconoView = UIImageView()
    private let nombreLabel = UILabel.crear(tamano: 30, peso: .bold)
    private let generoLabel = UILabel.crear(tamano: 15, peso: .semibold, color: Tema.cian)
    private let descripcionLabel = UILabel.crear(tamano: 17)
    private let instruccionesLabel = UILabel.crear(tamano: 15, color: Tema.textoSuave)
    private let recordLabel = UILabel.crear(tamano: 17, peso: .semibold, color: Tema.cian)
    private let jugarButton = BotonDegradado(titulo: "Jugar")
    private let favoritoButton = UIButton.enlace("Agregar a favoritos")

    override init() {
        super.init()
        iconoView.tintColor = Tema.cian
        iconoView.contentMode = .scaleAspectFit
        iconoView.heightAnchor.constraint(equalToConstant: 80).isActive = true

        jugarButton.addTarget(self, action: #selector(jugarTocado), for: .touchUpInside)
        favoritoButton.addTarget(self, action: #selector(favoritoTocado), for: .touchUpInside)

        let tarjeta = crearTarjeta(con: [descripcionLabel, instruccionesLabel, recordLabel])
        for vista in [iconoView, nombreLabel, generoLabel, tarjeta, jugarButton, favoritoButton] {
            contenido.addArrangedSubview(vista)
        }
        contenido.setCustomSpacing(6, after: nombreLabel)
        contenido.setCustomSpacing(24, after: generoLabel)
        contenido.setCustomSpacing(24, after: tarjeta)
    }

    required init?(coder: NSCoder) {
        fatalError("Esta vista se crea por código")
    }

    func mostrar(nombre: String, genero: String, icono: String, descripcion: String, instrucciones: String) {
        nombreLabel.text = nombre
        generoLabel.text = genero
        iconoView.image = UIImage(systemName: icono)
        descripcionLabel.text = descripcion
        instruccionesLabel.text = instrucciones
    }

    func mostrarProgreso(record: String, esFavorito: Bool) {
        recordLabel.text = record
        favoritoButton.configuration?.attributedTitle = .negrita(
            esFavorito ? "Quitar de favoritos" : "Agregar a favoritos",
            tamano: 16
        )
        favoritoButton.configuration?.image = UIImage(systemName: esFavorito ? "heart.fill" : "heart")
        favoritoButton.configuration?.imagePadding = 8
        favoritoButton.configuration?.baseForegroundColor = esFavorito ? Tema.error : Tema.cian
    }

    @objc private func jugarTocado() {
        alJugar?()
    }

    @objc private func favoritoTocado() {
        alCambiarFavorito?()
    }
}
