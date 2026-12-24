//
//  RegistroViewController.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

/// Revisa los datos del registro y crea la cuenta.
final class RegistroViewController: UIViewController {

    var alCrearCuenta: ((String) -> Void)?

    private let vista = RegistroView()
    private var yaIntentoCrear = false

    override func loadView() {
        view = vista
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Crear cuenta"
        vista.alCrear = { [weak self] in self?.crear() }
        vista.alCambiarTexto = { [weak self] in self?.revisarMientrasEscribe() }
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
    }

    private func crear() {
        guard !vista.cargando else { return }
        yaIntentoCrear = true
        guard camposCorrectos() else {
            UINotificationFeedbackGenerator().notificationOccurred(.error)
            return
        }

        let usuario = Cuentas.normalizar(vista.usuario)
        let contrasena = vista.contrasena
        vista.cargando = true
        // Sin botón de atrás mientras se crea la cuenta
        navigationItem.hidesBackButton = true

        Task {
            try? await Task.sleep(nanoseconds: 600_000_000)
            vista.cargando = false
            navigationItem.hidesBackButton = false
            guardarCuenta(usuario: usuario, contrasena: contrasena)
        }
    }

    private func guardarCuenta(usuario: String, contrasena: String) {
        guard !Cuentas.existe(usuario) else {
            vista.mostrarErrores(
                usuario: "Ese usuario ya existe, escoge otro",
                contrasena: nil,
                confirmacion: nil
            )
            return
        }
        guard Cuentas.crear(usuario: usuario, contrasena: contrasena) else {
            mostrarAviso(titulo: "No se pudo crear la cuenta", mensaje: "Intenta otra vez.")
            return
        }
        alCrearCuenta?(usuario)
    }

    private func revisarMientrasEscribe() {
        guard yaIntentoCrear else { return }
        _ = camposCorrectos()
    }

    private func camposCorrectos() -> Bool {
        let errorUsuario = ValidadorCuenta.errorDeUsuario(vista.usuario)
        let errorContrasena = ValidadorCuenta.errorDeContrasena(vista.contrasena)
        let errorConfirmacion = ValidadorCuenta.errorDeConfirmacion(
            vista.confirmacion,
            contrasena: vista.contrasena
        )
        vista.mostrarErrores(
            usuario: errorUsuario,
            contrasena: errorContrasena,
            confirmacion: errorConfirmacion
        )
        return errorUsuario == nil && errorContrasena == nil && errorConfirmacion == nil
    }
}
