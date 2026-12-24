//
//  CampoLogin.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

/// Campo de texto con ícono, ojito y mensaje de error.
final class CampoLogin: UIView {

    let textField = UITextField()

    private let caja = UIView()
    private let iconoView = UIImageView()
    private let ojoButton = UIButton(type: .system)
    private let errorLabel = UILabel()
    private let columna = UIStackView()
    private var tieneError = false

    init(placeholder: String, icono: String, esContrasena: Bool = false) {
        super.init(frame: .zero)
        configurarCaja(placeholder: placeholder, icono: icono, esContrasena: esContrasena)
        configurarError()
        acomodar(esContrasena: esContrasena)
        actualizarColores()
    }

    required init?(coder: NSCoder) {
        fatalError("Esta vista se crea por código")
    }

    /// Muestra el mensaje en rojo. Con nil, lo quita.
    func mostrarError(_ mensaje: String?) {
        let habiaError = tieneError
        tieneError = mensaje != nil

        if let mensaje {
            errorLabel.text = mensaje
        }
        actualizarColores()

        guard habiaError != tieneError else { return }
        UIView.animate(withDuration: 0.25) {
            self.errorLabel.isHidden = !self.tieneError
            self.errorLabel.alpha = self.tieneError ? 1 : 0
            self.window?.layoutIfNeeded()
        }
    }

    private func configurarCaja(placeholder: String, icono: String, esContrasena: Bool) {
        caja.backgroundColor = Tema.relleno
        caja.layer.cornerRadius = 16
        caja.layer.cornerCurve = .continuous
        caja.layer.borderWidth = 1.2
        caja.layer.shadowOffset = .zero
        caja.layer.shadowRadius = 10
        caja.layer.shadowOpacity = 0

        iconoView.image = UIImage(systemName: icono)
        iconoView.contentMode = .scaleAspectFit

        textField.textColor = Tema.texto
        textField.tintColor = Tema.cian
        textField.font = .systemFont(ofSize: 16)
        textField.isSecureTextEntry = esContrasena
        textField.autocapitalizationType = .none
        textField.autocorrectionType = .no
        textField.accessibilityLabel = placeholder
        textField.attributedPlaceholder = NSAttributedString(
            string: placeholder,
            attributes: [.foregroundColor: Tema.textoSuave]
        )
        textField.addTarget(self, action: #selector(cambioElEnfoque), for: .editingDidBegin)
        textField.addTarget(self, action: #selector(cambioElEnfoque), for: .editingDidEnd)

        ojoButton.setImage(UIImage(systemName: "eye"), for: .normal)
        ojoButton.tintColor = Tema.textoSuave
        ojoButton.accessibilityLabel = "Mostrar contraseña"
        ojoButton.addTarget(self, action: #selector(ojoTocado), for: .touchUpInside)
    }

    private func configurarError() {
        errorLabel.textColor = Tema.error
        errorLabel.font = .systemFont(ofSize: 13, weight: .medium)
        errorLabel.numberOfLines = 0
        errorLabel.isHidden = true
        errorLabel.alpha = 0
    }

    private func acomodar(esContrasena: Bool) {
        let fila = UIStackView(arrangedSubviews: [iconoView, textField])
        fila.spacing = 12
        fila.alignment = .center
        fila.translatesAutoresizingMaskIntoConstraints = false
        if esContrasena {
            fila.addArrangedSubview(ojoButton)
        }
        caja.addSubview(fila)

        columna.axis = .vertical
        columna.spacing = 6
        columna.addArrangedSubview(caja)
        columna.addArrangedSubview(errorLabel)
        columna.translatesAutoresizingMaskIntoConstraints = false
        addSubview(columna)

        NSLayoutConstraint.activate([
            caja.heightAnchor.constraint(equalToConstant: 54),

            iconoView.widthAnchor.constraint(equalToConstant: 22),
            iconoView.heightAnchor.constraint(equalToConstant: 22),
            ojoButton.widthAnchor.constraint(equalToConstant: 44),
            ojoButton.heightAnchor.constraint(equalToConstant: 44),
            textField.heightAnchor.constraint(equalToConstant: 44),

            fila.leadingAnchor.constraint(equalTo: caja.leadingAnchor, constant: 16),
            fila.trailingAnchor.constraint(
                equalTo: caja.trailingAnchor,
                constant: esContrasena ? -6 : -16
            ),
            fila.centerYAnchor.constraint(equalTo: caja.centerYAnchor),

            columna.topAnchor.constraint(equalTo: topAnchor),
            columna.leadingAnchor.constraint(equalTo: leadingAnchor),
            columna.trailingAnchor.constraint(equalTo: trailingAnchor),
            columna.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        columna.layoutIfNeeded()
        // La sombra sigue solo el contorno, para que brille el borde y no el relleno
        let contorno = UIBezierPath(roundedRect: caja.bounds, cornerRadius: 16).cgPath
        caja.layer.shadowPath = contorno.copy(
            strokingWithWidth: 3,
            lineCap: .round,
            lineJoin: .round,
            miterLimit: 1
        )
    }

    @objc private func cambioElEnfoque() {
        actualizarColores()
    }

    @objc private func ojoTocado() {
        textField.isSecureTextEntry.toggle()
        let oculta = textField.isSecureTextEntry
        ojoButton.setImage(UIImage(systemName: oculta ? "eye" : "eye.slash"), for: .normal)
        ojoButton.accessibilityLabel = oculta ? "Mostrar contraseña" : "Ocultar contraseña"
    }

    private func actualizarColores() {
        let enfocado = textField.isEditing
        let color: UIColor

        if tieneError {
            color = Tema.error
        } else if enfocado {
            color = Tema.cian
        } else {
            color = Tema.borde
        }

        iconoView.tintColor = (tieneError || enfocado) ? color : Tema.textoSuave
        caja.layer.shadowColor = color.cgColor
        animarCaja("borderColor", hasta: color.cgColor)
        animarCaja("shadowOpacity", hasta: enfocado ? Float(0.55) : Float(0))
    }

    private func animarCaja(_ propiedad: String, hasta valor: Any) {
        let animacion = CABasicAnimation(keyPath: propiedad)
        animacion.fromValue = caja.layer.presentation()?.value(forKeyPath: propiedad)
        animacion.toValue = valor
        animacion.duration = 0.25
        caja.layer.setValue(valor, forKeyPath: propiedad)
        caja.layer.add(animacion, forKey: propiedad)
    }
}
