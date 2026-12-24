//
//  PantallaView.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

/// Base de todas las pantallas: fondo, desplazamiento y una columna centrada.
/// Cada pantalla solo agrega sus elementos a `contenido`.
class PantallaView: UIView {

    let contenido = UIStackView()

    private let fondo = FondoNeon()
    private let scrollView = UIScrollView()
    private let contenedor = UIView()

    init() {
        super.init(frame: .zero)
        backgroundColor = Tema.fondoAbajo

        contenido.axis = .vertical
        contenido.spacing = 16
        scrollView.keyboardDismissMode = .interactive
        scrollView.showsVerticalScrollIndicator = false

        for vista in [fondo, scrollView, contenedor, contenido] {
            vista.translatesAutoresizingMaskIntoConstraints = false
        }
        addSubview(fondo)
        addSubview(scrollView)
        scrollView.addSubview(contenedor)
        contenedor.addSubview(contenido)
        activarReglas()

        // Tocar fuera de los campos cierra el teclado
        let toque = UITapGestureRecognizer(target: self, action: #selector(cerrarTeclado))
        toque.cancelsTouchesInView = false
        toque.delegate = self
        addGestureRecognizer(toque)
    }

    required init?(coder: NSCoder) {
        fatalError("Esta vista se crea por código")
    }

    private func activarReglas() {
        // En iPhone usa casi todo el ancho; en iPad se detiene en 440 puntos
        let ancho = contenido.widthAnchor.constraint(equalTo: contenedor.widthAnchor, constant: -40)
        ancho.priority = .defaultHigh

        NSLayoutConstraint.activate([
            fondo.topAnchor.constraint(equalTo: topAnchor),
            fondo.leadingAnchor.constraint(equalTo: leadingAnchor),
            fondo.trailingAnchor.constraint(equalTo: trailingAnchor),
            fondo.bottomAnchor.constraint(equalTo: bottomAnchor),

            scrollView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: keyboardLayoutGuide.topAnchor),

            contenedor.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contenedor.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contenedor.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contenedor.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contenedor.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),
            contenedor.heightAnchor.constraint(
                greaterThanOrEqualTo: scrollView.frameLayoutGuide.heightAnchor
            ),

            ancho,
            contenido.widthAnchor.constraint(lessThanOrEqualToConstant: 440),
            contenido.centerXAnchor.constraint(equalTo: contenedor.centerXAnchor),
            contenido.centerYAnchor.constraint(equalTo: contenedor.centerYAnchor),
            contenido.topAnchor.constraint(greaterThanOrEqualTo: contenedor.topAnchor, constant: 16),
            contenido.bottomAnchor.constraint(lessThanOrEqualTo: contenedor.bottomAnchor, constant: -16)
        ])
    }

    /// Mete los elementos en una tarjeta de vidrio, uno debajo del otro.
    func crearTarjeta(con elementos: [UIView], espacio: CGFloat = 16) -> TarjetaCristal {
        let tarjeta = TarjetaCristal()
        let columna = UIStackView(arrangedSubviews: elementos)
        columna.axis = .vertical
        columna.spacing = espacio
        columna.translatesAutoresizingMaskIntoConstraints = false
        tarjeta.contenido.addSubview(columna)

        NSLayoutConstraint.activate([
            columna.topAnchor.constraint(equalTo: tarjeta.contenido.topAnchor, constant: 24),
            columna.leadingAnchor.constraint(equalTo: tarjeta.contenido.leadingAnchor, constant: 22),
            columna.trailingAnchor.constraint(equalTo: tarjeta.contenido.trailingAnchor, constant: -22),
            columna.bottomAnchor.constraint(equalTo: tarjeta.contenido.bottomAnchor, constant: -24)
        ])
        return tarjeta
    }

    @objc func cerrarTeclado() {
        endEditing(true)
    }
}

extension PantallaView: UIGestureRecognizerDelegate {

    // Los botones no cierran el teclado; cada pantalla decide cuándo hacerlo
    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch) -> Bool {
        !(touch.view is UIControl)
    }
}
