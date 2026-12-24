//
//  CatalogoView.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

final class CatalogoView: UIView {

    var alBuscar: ((String) -> Void)?
    var alCambiarFiltro: ((Int) -> Void)?

    /// El controlador le pone los datos a la lista.
    let tabla = UITableView(frame: .zero, style: .plain)

    private let fondo = FondoNeon()
    private let saludoLabel = UILabel.crear(tamano: 26, peso: .bold)
    private let puntosLabel = UILabel.crear(tamano: 16, peso: .medium, color: Tema.cian)
    private let buscador = UISearchBar()
    private let filtros: UISegmentedControl
    private let vacioLabel = UILabel.crear(tamano: 17, color: Tema.textoSuave)

    init(filtros nombres: [String]) {
        filtros = UISegmentedControl(items: nombres)
        super.init(frame: .zero)
        backgroundColor = Tema.fondoAbajo
        configurar()
        acomodar()
    }

    required init?(coder: NSCoder) {
        fatalError("Esta vista se crea por código")
    }

    func mostrarEncabezado(saludo: String, puntos: String) {
        saludoLabel.text = saludo
        puntosLabel.text = puntos
    }

    /// Con nil quita el mensaje de lista vacía.
    func mostrarVacio(_ mensaje: String?) {
        vacioLabel.text = mensaje
        tabla.backgroundView = mensaje == nil ? nil : vacioLabel
    }

    private func configurar() {
        saludoLabel.textAlignment = .natural
        saludoLabel.numberOfLines = 1
        saludoLabel.adjustsFontSizeToFitWidth = true
        saludoLabel.minimumScaleFactor = 0.6
        puntosLabel.textAlignment = .natural

        buscador.placeholder = "Buscar un juego"
        buscador.searchBarStyle = .minimal
        buscador.delegate = self

        filtros.selectedSegmentIndex = 0
        filtros.addTarget(self, action: #selector(filtroCambio), for: .valueChanged)

        tabla.backgroundColor = .clear
        tabla.separatorStyle = .none
        tabla.keyboardDismissMode = .onDrag
        tabla.rowHeight = UITableView.automaticDimension
        tabla.estimatedRowHeight = 90
        tabla.register(JuegoCell.self, forCellReuseIdentifier: JuegoCell.identificador)
    }

    private func acomodar() {
        let textos = UIStackView(arrangedSubviews: [saludoLabel, puntosLabel])
        textos.axis = .vertical
        textos.spacing = 4

        for vista in [fondo, textos, buscador, filtros, tabla] {
            vista.translatesAutoresizingMaskIntoConstraints = false
            addSubview(vista)
        }

        NSLayoutConstraint.activate([
            fondo.topAnchor.constraint(equalTo: topAnchor),
            fondo.leadingAnchor.constraint(equalTo: leadingAnchor),
            fondo.trailingAnchor.constraint(equalTo: trailingAnchor),
            fondo.bottomAnchor.constraint(equalTo: bottomAnchor),

            textos.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 8),
            textos.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            textos.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),

            buscador.topAnchor.constraint(equalTo: textos.bottomAnchor, constant: 8),
            buscador.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 12),
            buscador.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -12),

            filtros.topAnchor.constraint(equalTo: buscador.bottomAnchor, constant: 8),
            filtros.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            filtros.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),

            tabla.topAnchor.constraint(equalTo: filtros.bottomAnchor, constant: 10),
            tabla.leadingAnchor.constraint(equalTo: leadingAnchor),
            tabla.trailingAnchor.constraint(equalTo: trailingAnchor),
            tabla.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }

    @objc private func filtroCambio() {
        alCambiarFiltro?(filtros.selectedSegmentIndex)
    }
}

// MARK: - Buscador

extension CatalogoView: UISearchBarDelegate {

    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        alBuscar?(searchText)
    }

    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
    }
}
