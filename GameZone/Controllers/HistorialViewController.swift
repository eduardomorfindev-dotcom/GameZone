//
//  HistorialViewController.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

/// Lista de las últimas partidas.
final class HistorialViewController: UIViewController {

    private let progreso: Progreso
    private let vista = HistorialView()
    private var partidas: [PartidaGuardada] = []

    init(progreso: Progreso) {
        self.progreso = progreso
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("Esta pantalla se crea por código")
    }

    override func loadView() {
        view = vista
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Historial"
        vista.tabla.dataSource = self
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Borrar",
            style: .plain,
            target: self,
            action: #selector(borrarTocado)
        )
        actualizar()
    }

    private func actualizar() {
        partidas = progreso.historial
        navigationItem.rightBarButtonItem?.isEnabled = !partidas.isEmpty
        vista.mostrarVacio(partidas.isEmpty)
        vista.tabla.reloadData()
    }

    @objc private func borrarTocado() {
        confirmar(
            titulo: "¿Borrar el historial?",
            mensaje: "Tus récords no se borran.",
            boton: "Borrar"
        ) { [weak self] in
            self?.progreso.borrarHistorial()
            self?.actualizar()
        }
    }
}

extension HistorialViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        partidas.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let celda = tableView.dequeueReusableCell(
            withIdentifier: HistorialView.identificador,
            for: indexPath
        )
        let partida = partidas[indexPath.row]
        let juego = Catalogo.juego(id: partida.juegoID)
        let fecha = partida.fecha.formatted(
            Date.FormatStyle(
                date: .abbreviated,
                time: .shortened,
                locale: Locale(identifier: "es_MX")
            )
        )
        vista.llenar(
            celda,
            titulo: juego?.nombre ?? "Juego",
            detalle: "\(partida.puntos) puntos · \(fecha)",
            icono: juego?.icono ?? "gamecontroller.fill"
        )
        return celda
    }
}
