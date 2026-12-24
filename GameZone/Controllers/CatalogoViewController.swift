//
//  CatalogoViewController.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

/// Pantalla principal: busca, filtra y abre los juegos.
final class CatalogoViewController: UIViewController {

    var alCerrarSesion: (() -> Void)?

    private let usuario: String
    private let progreso: Progreso
    private let vista = CatalogoView(filtros: Catalogo.Filtro.allCases.map { $0.nombre })
    private var texto = ""
    private var filtro = Catalogo.Filtro.todos
    private var juegos: [Juego] = []

    init(usuario: String) {
        self.usuario = usuario
        self.progreso = Progreso(usuario: usuario)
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
        title = "GameZone"
        navigationItem.backButtonTitle = "Juegos"
        vista.tabla.dataSource = self
        vista.tabla.delegate = self
        vista.alBuscar = { [weak self] texto in
            self?.texto = texto
            self?.actualizar()
        }
        vista.alCambiarFiltro = { [weak self] indice in
            self?.filtro = Catalogo.Filtro(rawValue: indice) ?? .todos
            self?.actualizar()
        }
        configurarBarra()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        actualizar()
    }

    private func configurarBarra() {
        let historial = UIBarButtonItem(
            image: UIImage(systemName: "clock.arrow.circlepath"),
            style: .plain,
            target: self,
            action: #selector(abrirHistorial)
        )
        historial.accessibilityLabel = "Historial"
        let salir = UIBarButtonItem(
            image: UIImage(systemName: "rectangle.portrait.and.arrow.right"),
            style: .plain,
            target: self,
            action: #selector(salirTocado)
        )
        salir.accessibilityLabel = "Cerrar sesión"
        navigationItem.leftBarButtonItem = historial
        navigationItem.rightBarButtonItem = salir
    }

    private func actualizar() {
        // Si entró con correo, saluda solo con lo que va antes del @
        let nombre = usuario.components(separatedBy: "@").first ?? usuario
        vista.mostrarEncabezado(
            saludo: "¡Hola, \(nombre)!",
            puntos: "\(progreso.puntosTotales) puntos en total"
        )

        juegos = Catalogo.buscar(texto, filtro: filtro, favoritos: progreso.favoritos)
        vista.mostrarVacio(juegos.isEmpty ? mensajeVacio : nil)
        vista.tabla.reloadData()
    }

    private var mensajeVacio: String {
        if filtro == .favoritos && texto.isEmpty {
            return "Toca el corazón de un juego para guardarlo aquí"
        }
        return "No encontramos ese juego"
    }

    // MARK: - Acciones

    @objc private func abrirHistorial() {
        let historial = HistorialViewController(progreso: progreso)
        navigationController?.pushViewController(historial, animated: true)
    }

    @objc private func salirTocado() {
        confirmar(
            titulo: "¿Cerrar sesión?",
            mensaje: "Tus récords se quedan guardados.",
            boton: "Cerrar sesión"
        ) { [weak self] in
            self?.alCerrarSesion?()
        }
    }
}

// MARK: - Lista de juegos

extension CatalogoViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        juegos.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let celda = tableView.dequeueReusableCell(
            withIdentifier: JuegoCell.identificador,
            for: indexPath
        )
        guard let celda = celda as? JuegoCell else { return celda }

        let juego = juegos[indexPath.row]
        celda.mostrar(
            nombre: juego.nombre,
            detalle: "\(juego.genero.rawValue) · Récord: \(progreso.record(de: juego.id))",
            icono: juego.icono,
            esFavorito: progreso.favoritos.contains(juego.id)
        )
        celda.alTocarFavorito = { [weak self] in
            self?.progreso.cambiarFavorito(juego.id)
            self?.actualizar()
        }
        return celda
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let detalle = DetalleViewController(juego: juegos[indexPath.row], progreso: progreso)
        navigationController?.pushViewController(detalle, animated: true)
    }
}
