//
//  LoginView.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

final class LoginView: PantallaView {

    // MARK: - Avisos para el controlador

    var alEntrar: (() -> Void)?
    var alRegistrarse: (() -> Void)?
    var alCambiarTexto: (() -> Void)?

    // MARK: - Datos que escribió la persona

    var usuario: String { usuarioCampo.textField.text ?? "" }
    var contrasena: String { contrasenaCampo.textField.text ?? "" }
    var quiereRecordar: Bool { recordarButton.isSelected }

    var cargando: Bool {
        get { entrarButton.cargando }
        set {
            entrarButton.cargando = newValue
            registroButton.isEnabled = !newValue
        }
    }

    // MARK: - Elementos

    private let usuarioCampo = CampoLogin(placeholder: "Correo o usuario", icono: "person.fill")
    private let contrasenaCampo = CampoLogin(
        placeholder: "Contraseña",
        icono: "lock.fill",
        esContrasena: true
    )
    private let recordarButton = UIButton(type: .system)
    private let entrarButton = BotonDegradado(titulo: "Iniciar sesión")
    private let registroButton = UIButton.enlace("¿No tienes cuenta? Regístrate", tamano: 15)

    override init() {
        super.init()
        configurarCampos()
        configurarRecordar()
        acomodar()
        entrarButton.addTarget(self, action: #selector(entrarTocado), for: .touchUpInside)
        registroButton.addTarget(self, action: #selector(registroTocado), for: .touchUpInside)
    }

    required init?(coder: NSCoder) {
        fatalError("Esta vista se crea por código")
    }

    func mostrarErrores(usuario: String?, contrasena: String?) {
        usuarioCampo.mostrarError(usuario)
        contrasenaCampo.mostrarError(contrasena)
    }

    // MARK: - Configuración

    private func configurarCampos() {
        let usuario = usuarioCampo.textField
        usuario.keyboardType = .emailAddress
        usuario.textContentType = .username
        usuario.returnKeyType = .next
        usuario.delegate = self
        usuario.addTarget(self, action: #selector(textoCambio), for: .editingChanged)

        let contrasena = contrasenaCampo.textField
        contrasena.textContentType = .password
        contrasena.returnKeyType = .go
        contrasena.delegate = self
        contrasena.addTarget(self, action: #selector(textoCambio), for: .editingChanged)
    }

    private func configurarRecordar() {
        var estilo = UIButton.Configuration.plain()
        estilo.attributedTitle = .negrita("Mantener mi sesión abierta", tamano: 14)
        estilo.imagePadding = 8
        estilo.contentInsets = .zero
        recordarButton.configuration = estilo
        recordarButton.contentHorizontalAlignment = .leading
        recordarButton.changesSelectionAsPrimaryAction = true
        recordarButton.configurationUpdateHandler = { boton in
            let marcado = boton.isSelected
            boton.configuration?.image = UIImage(
                systemName: marcado ? "checkmark.square.fill" : "square"
            )
            boton.configuration?.baseForegroundColor = marcado ? Tema.cian : Tema.textoSuave
            boton.configuration?.background.backgroundColor = .clear
        }
        recordarButton.isSelected = true
        recordarButton.heightAnchor.constraint(equalToConstant: 44).isActive = true
    }

    private func acomodar() {
        let encabezado = crearEncabezado()
        let tarjeta = crearTarjeta(con: [usuarioCampo, contrasenaCampo, recordarButton, entrarButton])

        contenido.addArrangedSubview(encabezado)
        contenido.addArrangedSubview(tarjeta)
        contenido.addArrangedSubview(registroButton)
        contenido.setCustomSpacing(28, after: encabezado)
    }

    private func crearEncabezado() -> UIView {
        let logo = UIImageView(image: UIImage(systemName: "gamecontroller.fill"))
        logo.tintColor = Tema.cian
        logo.contentMode = .scaleAspectFit
        logo.heightAnchor.constraint(equalToConstant: 48).isActive = true

        let letra = UIFont.systemFont(ofSize: 36, weight: .black, width: .expanded)
        let nombre = NSMutableAttributedString(
            string: "GAME",
            attributes: [.font: letra, .foregroundColor: Tema.texto]
        )
        nombre.append(NSAttributedString(
            string: "ZONE",
            attributes: [.font: letra, .foregroundColor: Tema.cian]
        ))

        let tituloLabel = UILabel()
        tituloLabel.attributedText = nombre
        tituloLabel.textAlignment = .center
        tituloLabel.adjustsFontSizeToFitWidth = true
        tituloLabel.minimumScaleFactor = 0.6
        tituloLabel.accessibilityLabel = "GameZone"

        let subtituloLabel = UILabel.crear("Tu arena, tus logros", tamano: 16, color: Tema.textoSuave)

        let encabezado = UIStackView(arrangedSubviews: [logo, tituloLabel, subtituloLabel])
        encabezado.axis = .vertical
        encabezado.spacing = 6
        return encabezado
    }

    // MARK: - Toques

    @objc private func entrarTocado() {
        cerrarTeclado()
        alEntrar?()
    }

    @objc private func registroTocado() {
        alRegistrarse?()
    }

    @objc private func textoCambio() {
        alCambiarTexto?()
    }
}

// MARK: - Teclado

extension LoginView: UITextFieldDelegate {

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField === usuarioCampo.textField {
            contrasenaCampo.textField.becomeFirstResponder()
        } else {
            entrarTocado()
        }
        return true
    }
}
