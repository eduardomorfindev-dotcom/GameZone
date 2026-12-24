//
//  HistorialView.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

final class HistorialView: UIView {

    static let identificador = "PartidaCell"

    /// El controlador le pone los datos a la lista.
    let tabla = UITableView(frame: .zero, style: .plain)

    private let fondo = FondoNeon()
    private let vacioLabel = UILabel.crear(
        "Todavía no juegas ninguna partida",
        tamano: 17,
        color: Tema.textoSuave
    )

    init() {
        super.init(frame: .zero)
        backgroundColor = Tema.fondoAbajo
        tabla.backgroundColor = .clear
        tabla.separatorColor = Tema.borde
        tabla.allowsSelection = false
        tabla.register(UITableViewCell.self, forCellReuseIdentifier: Self.identificador)

        for vista in [fondo, tabla] {
            vista.translatesAutoresizingMaskIntoConstraints = false
            addSubview(vista)
            NSLayoutConstraint.activate([
                vista.topAnchor.constraint(equalTo: topAnchor),
                vista.leadingAnchor.constraint(equalTo: leadingAnchor),
                vista.trailingAnchor.constraint(equalTo: trailingAnchor),
                vista.bottomAnchor.constraint(equalTo: bottomAnchor)
            ])
        }
    }

    required init?(coder: NSCoder) {
        fatalError("Esta vista se crea por código")
    }

    func mostrarVacio(_ estaVacio: Bool) {
        tabla.backgroundView = estaVacio ? vacioLabel : nil
    }

    func llenar(_ celda: UITableViewCell, titulo: String, detalle: String, icono: String) {
        var datos = UIListContentConfiguration.subtitleCell()
        datos.text = titulo
        datos.secondaryText = detalle
        datos.image = UIImage(systemName: icono)
        datos.textProperties.color = Tema.texto
        datos.secondaryTextProperties.color = Tema.textoSuave
        datos.imageProperties.tintColor = Tema.cian
        celda.contentConfiguration = datos
        celda.backgroundColor = .clear
    }
}
