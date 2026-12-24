//
//  TriviaView.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

final class TriviaView: PantallaView {

    var alResponder: ((String) -> Void)?
    var alContinuar: (() -> Void)?

    private let avanceLabel = UILabel.crear(tamano: 15, peso: .semibold, color: Tema.textoSuave, renglones: 1)
    private let tiempoLabel = UILabel.crear(tamano: 15, peso: .bold, color: Tema.cian, renglones: 1)
    private let barra = UIProgressView(progressViewStyle: .default)
    private let preguntaLabel = UILabel.crear(tamano: 22, peso: .bold)
    private let opcionesStack = UIStackView()
    private let mensajeLabel = UILabel.crear(tamano: 16, peso: .semibold)
    private let continuarButton = BotonDegradado(titulo: "Siguiente")
    private let pie = UIStackView()

    override init() {
        super.init()
        barra.progressTintColor = Tema.cian
        barra.trackTintColor = Tema.borde
        opcionesStack.axis = .vertical
        opcionesStack.spacing = 12

        pie.axis = .vertical
        pie.spacing = 14
        pie.addArrangedSubview(mensajeLabel)
        pie.addArrangedSubview(continuarButton)
        continuarButton.addTarget(self, action: #selector(continuarTocado), for: .touchUpInside)

        let filaArriba = UIStackView(arrangedSubviews: [avanceLabel, UIView(), tiempoLabel])
        let tarjeta = crearTarjeta(con: [preguntaLabel])
        for vista in [filaArriba, barra, tarjeta, opcionesStack, pie] {
            contenido.addArrangedSubview(vista)
        }
        contenido.setCustomSpacing(10, after: filaArriba)
        contenido.setCustomSpacing(24, after: barra)
        contenido.setCustomSpacing(24, after: tarjeta)
        contenido.setCustomSpacing(20, after: opcionesStack)
    }

    required init?(coder: NSCoder) {
        fatalError("Esta vista se crea por código")
    }

    func mostrarPregunta(_ texto: String, opciones: [String], avance: String, progreso: Float) {
        preguntaLabel.text = texto
        avanceLabel.text = avance
        barra.setProgress(progreso, animated: true)
        mensajeLabel.text = " "
        pie.alpha = 0

        opcionesStack.arrangedSubviews.forEach { $0.removeFromSuperview() }
        for opcion in opciones {
            let boton = OpcionButton(texto: opcion)
            boton.addAction(UIAction { [weak self] _ in
                self?.alResponder?(opcion)
            }, for: .touchUpInside)
            opcionesStack.addArrangedSubview(boton)
        }
    }

    func mostrarTiempo(_ segundos: Int, urgente: Bool) {
        tiempoLabel.text = "\(segundos) s"
        tiempoLabel.textColor = urgente ? Tema.error : Tema.cian
    }

    func mostrarRespuesta(correcta: String, elegida: String?, mensaje: String, textoBoton: String) {
        for case let boton as OpcionButton in opcionesStack.arrangedSubviews {
            if boton.texto == correcta {
                boton.mostrar(.correcta)
            } else if boton.texto == elegida {
                boton.mostrar(.incorrecta)
            } else {
                boton.mostrar(.apagada)
            }
        }

        mensajeLabel.text = mensaje
        mensajeLabel.textColor = correcta == elegida ? Tema.acierto : Tema.error
        continuarButton.titulo = textoBoton
        UIAccessibility.post(notification: .announcement, argument: mensaje)
        UIView.animate(withDuration: 0.25) {
            self.pie.alpha = 1
        }
    }

    @objc private func continuarTocado() {
        alContinuar?()
    }
}
