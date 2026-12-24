//
//  RegistroView.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

final class RegistroView: PantallaView {

    var alCrear: (() -> Void)?
    var alCambiarTexto: (() -> Void)?

    var usuario: String { usuarioCampo.textField.text ?? "" }
    var contrasena: String { contrasenaCampo.textField.text ?? "" }
    var confirmacion: String { confirmarCampo.textField.text ?? "" }

    var cargando: Bool {
        get { crearButton.cargando }
        set { crearButton.cargando = newValue }
    }

    private let usuarioCampo = CampoLogin(placeholder: "Correo o usuario", icono: "person.fill")
    private let contrasenaCampo = CampoLogin(
        placeholder: "Contraseña",
        icono: "lock.fill",
        esContrasena: true
    )
    private let confirmarCampo = CampoLogin(
        placeholder: "Repite la contraseña",
        icono: "lock.fill",
        esContrasena: true
    )
    private let crearButton = BotonDegradado(titulo: "Crear cuenta")

    override init() {
        super.init()
        usuarioCampo.textField.keyboardType = .emailAddress
        for campo in [usuarioCampo, contrasenaCampo, confirmarCampo] {
            campo.textField.addTarget(self, action: #selector(textoCambio), for: .editingChanged)
        }
        crearButton.addTarget(self, action: #selector(crearTocado), for: .touchUpInside)

        contenido.addArrangedSubview(
            UILabel.crear("Crea tu cuenta para guardar tus récords", tamano: 17, color: Tema.textoSuave)
        )
        contenido.addArrangedSubview(
            crearTarjeta(con: [usuarioCampo, contrasenaCampo, confirmarCampo, crearButton])
        )
    }

    required init?(coder: NSCoder) {
        fatalError("Esta vista se crea por código")
    }

    func mostrarErrores(usuario: String?, contrasena: String?, confirmacion: String?) {
        usuarioCampo.mostrarError(usuario)
        contrasenaCampo.mostrarError(contrasena)
        confirmarCampo.mostrarError(confirmacion)
    }

    @objc private func crearTocado() {
        cerrarTeclado()
        alCrear?()
    }

    @objc private func textoCambio() {
        alCambiarTexto?()
    }
}
