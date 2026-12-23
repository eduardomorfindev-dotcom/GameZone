//
//  ViewController.swift
//  GameZone
//
//  Created by Pedro on 19/11/26.
//

import UIKit

class ViewController: UIViewController {

    let tituloLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBlue

        // Título
        tituloLabel.text = "Game Zone"
        tituloLabel.textColor = .white
        tituloLabel.font = .boldSystemFont(ofSize: 40)
        tituloLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tituloLabel)

        // Centrar el título en la pantalla
        tituloLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        tituloLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
    }
}
