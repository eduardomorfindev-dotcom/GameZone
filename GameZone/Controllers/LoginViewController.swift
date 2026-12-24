//
//  LoginViewController.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

/// Revisa los datos del login y abre la sesión.
final class LoginViewController: UIViewController {

    var alEntrar: ((String) -> Void)?

    private let vista = LoginView()
    private var yaIntentoEntrar = false

    override func loadView() {
        view = vista
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.backButtonTitle = "Entrar"
        vista.alEntrar = { [weak self] in self?.entrar() }
        vista.alRegistrarse = { [weak self] in self?.abrirRegistro() }
        vista.alCambiarTexto = { [weak self] in self?.revisarMientrasEscribe() }
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }

    private func entrar() {
        guard !vista.cargando else { return }
        yaIntentoEntrar = true
        guard camposCorrectos() else {
            UINotificationFeedbackGenerator().notificationOccurred(.error)
            return
        }

        let usuario = Cuentas.normalizar(vista.usuario)
        let contrasena = vista.contrasena
        vista.cargando = true

        Task {
            // Pausa corta para que se alcance a ver la rueda de carga
            try? await Task.sleep(nanoseconds: 600_000_000)
            vista.cargando = false
            terminarDeEntrar(usuario: usuario, contrasena: contrasena)
        }
    }

    private func terminarDeEntrar(usuario: String, contrasena: String) {
        switch Cuentas.revisar(usuario: usuario, contrasena: contrasena) {
        case .correcto:
            Sesion.iniciar(usuario: usuario, recordar: vista.quiereRecordar)
            alEntrar?(usuario)
        case .noExiste:
            vista.mostrarErrores(
                usuario: "Esa cuenta no existe. Toca Regístrate para crearla",
                contrasena: nil
            )
        case .contrasenaIncorrecta:
            vista.mostrarErrores(usuario: nil, contrasena: "La contraseña no es correcta")
        }
    }

    // Después del primer intento, los errores se actualizan mientras escribe
    private func revisarMientrasEscribe() {
        guard yaIntentoEntrar else { return }
        _ = camposCorrectos()
    }

    private func camposCorrectos() -> Bool {
        let errorUsuario = ValidadorCuenta.errorDeUsuario(vista.usuario)
        let errorContrasena = ValidadorCuenta.errorDeContrasena(vista.contrasena)
        vista.mostrarErrores(usuario: errorUsuario, contrasena: errorContrasena)
        return errorUsuario == nil && errorContrasena == nil
    }

    private func abrirRegistro() {
        let registro = RegistroViewController()
        registro.alCrearCuenta = { [weak self] usuario in
            Sesion.iniciar(usuario: usuario, recordar: true)
            self?.alEntrar?(usuario)
        }
        navigationController?.pushViewController(registro, animated: true)
    }
}
