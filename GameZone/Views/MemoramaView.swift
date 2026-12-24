//
//  MemoramaView.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

final class MemoramaView: PantallaView {

    var alTocarCarta: ((Int) -> Void)?

    private let movimientosLabel = UILabel.crear(tamano: 16, peso: .semibold, color: Tema.textoSuave, renglones: 1)
    private let parejasLabel = UILabel.crear(tamano: 16, peso: .bold, color: Tema.cian, renglones: 1)
    private let cartas: [CartaButton]
    private let columnas = 4

    init(cantidad: Int) {
        cartas = (0..<cantidad).map { _ in CartaButton() }
        super.init()

        let filaArriba = UIStackView(arrangedSubviews: [movimientosLabel, UIView(), parejasLabel])
        contenido.addArrangedSubview(filaArriba)
        contenido.addArrangedSubview(crearTablero())
    }

    required init?(coder: NSCoder) {
        fatalError("Esta vista se crea por código")
    }

    private func crearTablero() -> UIView {
        let tablero = UIStackView()
        tablero.axis = .vertical
        tablero.spacing = 10

        for inicio in stride(from: 0, to: cartas.count, by: columnas) {
            let fin = min(inicio + columnas, cartas.count)
            let fila = UIStackView(arrangedSubviews: Array(cartas[inicio..<fin]))
            fila.spacing = 10
            fila.distribution = .fillEqually
            tablero.addArrangedSubview(fila)
        }

        for (indice, carta) in cartas.enumerated() {
            carta.addAction(UIAction { [weak self] _ in
                self?.alTocarCarta?(indice)
            }, for: .touchUpInside)
        }
        return tablero
    }

    func mostrarCarta(_ indice: Int, figura: String, conPareja: Bool) {
        let carta = cartas[indice]
        UIView.transition(with: carta, duration: 0.25, options: .transitionFlipFromLeft) {
            carta.mostrarFigura(figura, conPareja: conPareja)
        }
    }

    func taparCarta(_ indice: Int) {
        let carta = cartas[indice]
        UIView.transition(with: carta, duration: 0.25, options: .transitionFlipFromRight) {
            carta.mostrarTapada()
        }
    }

    func mostrarAvance(movimientos: String, parejas: String) {
        movimientosLabel.text = movimientos
        parejasLabel.text = parejas
    }
}
