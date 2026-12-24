//
//  DetalleViewController.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

/// Muestra un juego, lo abre y guarda lo que pasó en la partida.
final class DetalleViewController: UIViewController {

    private let juego: Juego
    private let progreso: Progreso
    private let vista = DetalleView()

    init(juego: Juego, progreso: Progreso) {
        self.juego = juego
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
        vista.mostrar(
            nombre: juego.nombre,
            genero: juego.genero.rawValue,
            icono: juego.icono,
            descripcion: juego.descripcion,
            instrucciones: juego.instrucciones
        )
        vista.alJugar = { [weak self] in self?.jugar() }
        vista.alCambiarFavorito = { [weak self] in self?.cambiarFavorito() }
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        actualizar()
    }

    private func actualizar() {
        vista.mostrarProgreso(
            record: "Tu récord: \(progreso.record(de: juego.id)) de 100",
            esFavorito: progreso.favoritos.contains(juego.id)
        )
    }

    private func cambiarFavorito() {
        progreso.cambiarFavorito(juego.id)
        actualizar()
    }

    // MARK: - Partida

    private func jugar() {
        abrirEncima(crearPartida())
    }

    private func crearPartida() -> UIViewController {
        let partida: JuegoViewController
        switch juego.tipo {
        case .trivia(let categoria):
            partida = TriviaViewController(categoria: categoria)
        case .memorama:
            partida = MemoramaViewController()
        case .adivinaNumero:
            partida = NumeroViewController()
        }
        partida.title = juego.nombre
        partida.alTerminar = { [weak self] resultado in
            self?.mostrarResultado(resultado)
        }
        return partida
    }

    private func mostrarResultado(_ resultado: ResultadoDeJuego) {
        let esRecord = progreso.guardarPartida(juegoID: juego.id, puntos: resultado.puntos)
        let pantalla = ResultadoViewController(resultado: resultado, esRecord: esRecord)
        pantalla.title = juego.nombre
        pantalla.alRepetir = { [weak self] in self?.jugar() }
        abrirEncima(pantalla)
    }

    /// Deja la pantalla nueva justo después del detalle.
    /// Así no se puede regresar a una partida que ya terminó.
    private func abrirEncima(_ pantalla: UIViewController) {
        guard let navegacion = navigationController,
              let posicion = navegacion.viewControllers.firstIndex(of: self) else { return }
        let anteriores = Array(navegacion.viewControllers.prefix(through: posicion))
        navegacion.setViewControllers(anteriores + [pantalla], animated: true)
    }
}
