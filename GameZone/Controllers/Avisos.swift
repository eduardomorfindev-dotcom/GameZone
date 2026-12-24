//
//  Avisos.swift
//  GameZone
//
//  Created by Pedro on 23/12/26.
//

import UIKit

/// Mensajes que usan varios controladores.
extension UIViewController {

    func mostrarAviso(titulo: String, mensaje: String) {
        let aviso = UIAlertController(title: titulo, message: mensaje, preferredStyle: .alert)
        aviso.addAction(UIAlertAction(title: "Aceptar", style: .default))
        present(aviso, animated: true)
    }

    /// Pregunta antes de hacer algo importante.
    func confirmar(
        titulo: String,
        mensaje: String,
        boton: String,
        alAceptar: @escaping () -> Void
    ) {
        let aviso = UIAlertController(title: titulo, message: mensaje, preferredStyle: .alert)
        aviso.addAction(UIAlertAction(title: "Cancelar", style: .cancel))
        aviso.addAction(UIAlertAction(title: boton, style: .destructive) { _ in alAceptar() })
        present(aviso, animated: true)
    }
}
