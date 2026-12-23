//
//  ViewController.swift
//  GameZone
//
//  Pantalla de inicio de sesión.
//

import UIKit

// MARK: - 1. Tema (colores)

enum Tema {
    static let fondoArriba = UIColor(red: 0.07, green: 0.08, blue: 0.17, alpha: 1)
    static let fondoAbajo = UIColor(red: 0.02, green: 0.03, blue: 0.07, alpha: 1)
    static let cian = UIColor(red: 0.13, green: 0.88, blue: 0.96, alpha: 1)
    static let violeta = UIColor(red: 0.55, green: 0.36, blue: 1.00, alpha: 1)
    static let error = UIColor(red: 1.00, green: 0.42, blue: 0.48, alpha: 1)
    static let texto = UIColor.white
    static let textoSuave = UIColor(white: 1, alpha: 0.68)
    static let borde = UIColor(white: 1, alpha: 0.16)
    static let relleno = UIColor(white: 1, alpha: 0.06)
}

// MARK: - 2. ValidadorLogin (Model)

enum ValidadorLogin {

    /// Regresa el mensaje de error, o nil si el dato está bien.
    static func errorDeUsuario(_ texto: String) -> String? {
        let limpio = texto.trimmingCharacters(in: .whitespacesAndNewlines)

        if limpio.isEmpty {
            return "Escribe tu correo o usuario"
        }
        if limpio.contains("@") {
            let formato = #"^[^\s@]+@[^\s@]+\.[^\s@]{2,}$"#
            let esValido = limpio.range(of: formato, options: .regularExpression) != nil
            return esValido ? nil : "Revisa tu correo, por ejemplo: nombre@correo.com"
        }
        return limpio.count >= 3 ? nil : "El usuario lleva al menos 3 caracteres"
    }

    static func errorDeContrasena(_ texto: String) -> String? {
        if texto.isEmpty {
            return "Escribe tu contraseña"
        }
        return texto.count >= 6 ? nil : "La contraseña lleva al menos 6 caracteres"
    }
}

// MARK: - 3. FondoNeon (View)

final class FondoNeon: UIView {

    private let base = CAGradientLayer()
    private let luzVioleta = CAGradientLayer()
    private let luzCian = CAGradientLayer()

    override init(frame: CGRect) {
        super.init(frame: frame)

        base.colors = [Tema.fondoArriba.cgColor, Tema.fondoAbajo.cgColor]
        layer.addSublayer(base)

        agregarLuz(luzVioleta, color: Tema.violeta, intensidad: 0.50)
        agregarLuz(luzCian, color: Tema.cian, intensidad: 0.32)
    }

    required init?(coder: NSCoder) {
        fatalError("Esta vista se crea por código")
    }

    private func agregarLuz(_ luz: CAGradientLayer, color: UIColor, intensidad: CGFloat) {
        luz.type = .radial
        luz.colors = [
            color.withAlphaComponent(intensidad).cgColor,
            color.withAlphaComponent(0).cgColor
        ]
        luz.startPoint = CGPoint(x: 0.5, y: 0.5)
        luz.endPoint = CGPoint(x: 1, y: 1)
        layer.addSublayer(luz)
    }

    override func layoutSubviews() {
        super.layoutSubviews()

        let lado = min(bounds.width, bounds.height) * 1.2

        CATransaction.begin()
        CATransaction.setDisableActions(true)
        base.frame = bounds
        luzVioleta.frame = CGRect(x: -lado * 0.45, y: -lado * 0.25, width: lado, height: lado)
        luzCian.frame = CGRect(
            x: bounds.width - lado * 0.55,
            y: bounds.height - lado * 0.70,
            width: lado,
            height: lado
        )
        CATransaction.commit()
    }
}

// MARK: - 4. TarjetaCristal (View)

final class TarjetaCristal: UIView {

    /// Aquí se agregan los elementos que van dentro de la tarjeta.
    var contenido: UIView { desenfoque.contentView }

    private let radio: CGFloat = 28
    private let desenfoque = UIVisualEffectView(
        effect: UIBlurEffect(style: .systemUltraThinMaterialDark)
    )
    private let bordeLuminoso = CAGradientLayer()
    private let formaDelBorde = CAShapeLayer()

    override init(frame: CGRect) {
        super.init(frame: frame)

        desenfoque.layer.cornerRadius = radio
        desenfoque.layer.cornerCurve = .continuous
        desenfoque.clipsToBounds = true
        desenfoque.translatesAutoresizingMaskIntoConstraints = false
        addSubview(desenfoque)

        NSLayoutConstraint.activate([
            desenfoque.topAnchor.constraint(equalTo: topAnchor),
            desenfoque.leadingAnchor.constraint(equalTo: leadingAnchor),
            desenfoque.trailingAnchor.constraint(equalTo: trailingAnchor),
            desenfoque.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])

        // Borde que se ilumina en dos esquinas
        bordeLuminoso.colors = [
            Tema.cian.withAlphaComponent(0.75).cgColor,
            UIColor(white: 1, alpha: 0.12).cgColor,
            Tema.violeta.withAlphaComponent(0.75).cgColor
        ]
        bordeLuminoso.startPoint = CGPoint(x: 0, y: 0)
        bordeLuminoso.endPoint = CGPoint(x: 1, y: 1)
        formaDelBorde.lineWidth = 1.2
        formaDelBorde.fillColor = UIColor.clear.cgColor
        formaDelBorde.strokeColor = UIColor.black.cgColor
        bordeLuminoso.mask = formaDelBorde
        layer.addSublayer(bordeLuminoso)
    }

    required init?(coder: NSCoder) {
        fatalError("Esta vista se crea por código")
    }

    override func layoutSubviews() {
        super.layoutSubviews()

        CATransaction.begin()
        CATransaction.setDisableActions(true)
        bordeLuminoso.frame = bounds
        formaDelBorde.frame = bounds
        formaDelBorde.path = UIBezierPath(
            roundedRect: bounds.insetBy(dx: 0.6, dy: 0.6),
            cornerRadius: radio
        ).cgPath
        CATransaction.commit()
    }
}

// MARK: - 5. CampoLogin (View)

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
        caja.layer.shadowPath = UIBezierPath(
            roundedRect: caja.bounds,
            cornerRadius: 16
        ).cgPath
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

// MARK: - 6. BotonDegradado (View)

final class BotonDegradado: UIButton {

    override class var layerClass: AnyClass { CAGradientLayer.self }

    private let rueda = UIActivityIndicatorView(style: .medium)
    private let titulo: String

    /// Con true muestra la rueda de carga y no deja tocar otra vez.
    var cargando = false {
        didSet {
            isUserInteractionEnabled = !cargando
            setTitle(cargando ? "" : titulo, for: .normal)
            accessibilityLabel = cargando ? "Iniciando sesión" : titulo
            if cargando {
                rueda.startAnimating()
            } else {
                rueda.stopAnimating()
            }
        }
    }

    override var isHighlighted: Bool {
        didSet {
            UIView.animate(withDuration: 0.15) {
                self.transform = self.isHighlighted
                    ? CGAffineTransform(scaleX: 0.97, y: 0.97)
                    : .identity
                self.alpha = self.isHighlighted ? 0.85 : 1
            }
        }
    }

    init(titulo: String) {
        self.titulo = titulo
        super.init(frame: .zero)

        if let degradado = layer as? CAGradientLayer {
            degradado.colors = [Tema.cian.cgColor, Tema.violeta.cgColor]
            degradado.startPoint = CGPoint(x: 0, y: 0.5)
            degradado.endPoint = CGPoint(x: 1, y: 0.5)
        }
        layer.cornerRadius = 16
        layer.cornerCurve = .continuous
        layer.shadowColor = Tema.violeta.cgColor
        layer.shadowOpacity = 0.5
        layer.shadowRadius = 14
        layer.shadowOffset = CGSize(width: 0, height: 6)

        setTitle(titulo, for: .normal)
        setTitleColor(Tema.fondoAbajo, for: .normal)
        titleLabel?.font = .systemFont(ofSize: 17, weight: .bold)

        // Efecto al pasar el puntero, para iPad con mouse o trackpad
        isPointerInteractionEnabled = true

        rueda.color = Tema.fondoAbajo
        rueda.translatesAutoresizingMaskIntoConstraints = false
        addSubview(rueda)

        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: 54),
            rueda.centerXAnchor.constraint(equalTo: centerXAnchor),
            rueda.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("Esta vista se crea por código")
    }
}

// MARK: - 7. ViewController (Controller)

final class ViewController: UIViewController {

    // MARK: Elementos de la pantalla

    private let fondo = FondoNeon()
    private let scrollView = UIScrollView()
    private let contenedor = UIView()
    private let encabezado = UIStackView()
    private let tarjeta = TarjetaCristal()

    private let usuarioCampo = CampoLogin(
        placeholder: "Correo o usuario",
        icono: "person.fill"
    )
    private let contrasenaCampo = CampoLogin(
        placeholder: "Contraseña",
        icono: "lock.fill",
        esContrasena: true
    )
    private let recordarButton = UIButton(type: .system)
    private let entrarButton = BotonDegradado(titulo: "Iniciar sesión")

    // MARK: Estado

    private let claveUsuario = "usuarioRecordado"
    private var yaSeAnimo = false
    private var revisarUsuario = false
    private var revisarContrasena = false

    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }

    // MARK: Ciclo de vida

    override func viewDidLoad() {
        super.viewDidLoad()
        overrideUserInterfaceStyle = .dark
        view.backgroundColor = Tema.fondoAbajo

        configurarEncabezado()
        configurarCampos()
        configurarRecordar()
        acomodarPantalla()
        cargarUsuarioRecordado()
        prepararAnimacion()

        entrarButton.addTarget(self, action: #selector(entrarTocado), for: .touchUpInside)

        // Tocar fuera de los campos cierra el teclado
        let toque = UITapGestureRecognizer(target: self, action: #selector(cerrarTeclado))
        toque.cancelsTouchesInView = false
        view.addGestureRecognizer(toque)
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        animarEntrada()
    }

    // MARK: Configuración

    private func configurarEncabezado() {
        let logo = UIImageView(image: UIImage(systemName: "gamecontroller.fill"))
        logo.tintColor = Tema.cian
        logo.contentMode = .scaleAspectFit
        logo.layer.shadowColor = Tema.cian.cgColor
        logo.layer.shadowOpacity = 0.8
        logo.layer.shadowRadius = 14
        logo.layer.shadowOffset = .zero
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

        let subtituloLabel = UILabel()
        subtituloLabel.text = "Tu arena, tus logros"
        subtituloLabel.textColor = Tema.textoSuave
        subtituloLabel.font = .systemFont(ofSize: 16)
        subtituloLabel.textAlignment = .center

        encabezado.axis = .vertical
        encabezado.spacing = 6
        encabezado.addArrangedSubview(logo)
        encabezado.addArrangedSubview(tituloLabel)
        encabezado.addArrangedSubview(subtituloLabel)
        encabezado.setCustomSpacing(12, after: logo)
    }

    private func configurarCampos() {
        let usuario = usuarioCampo.textField
        usuario.keyboardType = .emailAddress
        usuario.textContentType = .username
        usuario.returnKeyType = .next
        usuario.delegate = self
        usuario.addTarget(self, action: #selector(usuarioCambio), for: .editingChanged)
        usuario.addTarget(self, action: #selector(usuarioTermino), for: .editingDidEnd)

        let contrasena = contrasenaCampo.textField
        contrasena.textContentType = .password
        contrasena.returnKeyType = .go
        contrasena.delegate = self
        contrasena.addTarget(self, action: #selector(contrasenaCambio), for: .editingChanged)
        contrasena.addTarget(self, action: #selector(contrasenaTermino), for: .editingDidEnd)
    }

    private func configurarRecordar() {
        var estilo = UIButton.Configuration.plain()
        estilo.attributedTitle = textoDeBoton("Recordarme", tamano: 14)
        estilo.imagePadding = 8
        estilo.contentInsets = .zero
        recordarButton.configuration = estilo
        recordarButton.changesSelectionAsPrimaryAction = true
        recordarButton.configurationUpdateHandler = { boton in
            let marcado = boton.isSelected
            boton.configuration?.image = UIImage(
                systemName: marcado ? "checkmark.square.fill" : "square"
            )
            boton.configuration?.baseForegroundColor = marcado ? Tema.cian : Tema.textoSuave
            boton.configuration?.background.backgroundColor = .clear
        }
    }

    // MARK: Acomodo

    private func acomodarPantalla() {
        let olvideButton = crearEnlace("¿Olvidaste tu contraseña?", accion: #selector(olvideTocado))

        let filaOpciones = UIStackView(arrangedSubviews: [recordarButton, UIView(), olvideButton])
        filaOpciones.alignment = .center
        filaOpciones.heightAnchor.constraint(equalToConstant: 44).isActive = true

        let filaRapida = UIStackView(arrangedSubviews: [
            crearBotonRapido("Google", icono: "g.circle.fill", accion: #selector(googleTocado)),
            crearBotonRapido("Apple", icono: "apple.logo", accion: #selector(appleTocado))
        ])
        filaRapida.spacing = 12
        filaRapida.distribution = .fillEqually

        let formulario = UIStackView(arrangedSubviews: [
            usuarioCampo,
            contrasenaCampo,
            filaOpciones,
            entrarButton,
            crearSeparador(),
            filaRapida
        ])
        formulario.axis = .vertical
        formulario.spacing = 16
        formulario.setCustomSpacing(6, after: contrasenaCampo)
        formulario.setCustomSpacing(8, after: filaOpciones)
        formulario.setCustomSpacing(22, after: entrarButton)
        formulario.translatesAutoresizingMaskIntoConstraints = false
        tarjeta.contenido.addSubview(formulario)

        let preguntaLabel = UILabel()
        preguntaLabel.text = "¿No tienes cuenta?"
        preguntaLabel.textColor = Tema.textoSuave
        preguntaLabel.font = .systemFont(ofSize: 14)
        let filaRegistro = UIStackView(arrangedSubviews: [
            preguntaLabel,
            crearEnlace("Regístrate", accion: #selector(registroTocado))
        ])
        filaRegistro.spacing = 6
        filaRegistro.alignment = .center
        filaRegistro.heightAnchor.constraint(equalToConstant: 44).isActive = true

        let registroCentrado = UIStackView(arrangedSubviews: [filaRegistro])
        registroCentrado.axis = .vertical
        registroCentrado.alignment = .center

        let principal = UIStackView(arrangedSubviews: [encabezado, tarjeta, registroCentrado])
        principal.axis = .vertical
        principal.spacing = 28
        principal.setCustomSpacing(12, after: tarjeta)
        principal.translatesAutoresizingMaskIntoConstraints = false

        fondo.translatesAutoresizingMaskIntoConstraints = false
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.keyboardDismissMode = .interactive
        scrollView.showsVerticalScrollIndicator = false
        contenedor.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(fondo)
        view.addSubview(scrollView)
        scrollView.addSubview(contenedor)
        contenedor.addSubview(principal)

        // En iPhone usa casi todo el ancho; en iPad se detiene en 440 puntos
        let ancho = principal.widthAnchor.constraint(equalTo: contenedor.widthAnchor, constant: -40)
        ancho.priority = .defaultHigh

        NSLayoutConstraint.activate([
            fondo.topAnchor.constraint(equalTo: view.topAnchor),
            fondo.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            fondo.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            fondo.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.keyboardLayoutGuide.topAnchor),

            contenedor.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contenedor.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contenedor.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contenedor.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contenedor.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),
            contenedor.heightAnchor.constraint(
                greaterThanOrEqualTo: scrollView.frameLayoutGuide.heightAnchor
            ),

            ancho,
            principal.widthAnchor.constraint(lessThanOrEqualToConstant: 440),
            principal.centerXAnchor.constraint(equalTo: contenedor.centerXAnchor),
            principal.centerYAnchor.constraint(equalTo: contenedor.centerYAnchor),
            principal.topAnchor.constraint(greaterThanOrEqualTo: contenedor.topAnchor, constant: 20),
            principal.bottomAnchor.constraint(lessThanOrEqualTo: contenedor.bottomAnchor, constant: -12),

            formulario.topAnchor.constraint(equalTo: tarjeta.contenido.topAnchor, constant: 24),
            formulario.leadingAnchor.constraint(equalTo: tarjeta.contenido.leadingAnchor, constant: 22),
            formulario.trailingAnchor.constraint(equalTo: tarjeta.contenido.trailingAnchor, constant: -22),
            formulario.bottomAnchor.constraint(equalTo: tarjeta.contenido.bottomAnchor, constant: -24)
        ])
    }

    // MARK: Piezas que se repiten

    private func textoDeBoton(_ texto: String, tamano: CGFloat) -> AttributedString {
        AttributedString(
            texto,
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: tamano, weight: .semibold)
            ])
        )
    }

    private func crearEnlace(_ texto: String, accion: Selector) -> UIButton {
        var estilo = UIButton.Configuration.plain()
        estilo.attributedTitle = textoDeBoton(texto, tamano: 13)
        estilo.baseForegroundColor = Tema.cian
        estilo.contentInsets = NSDirectionalEdgeInsets(top: 12, leading: 0, bottom: 12, trailing: 0)

        let boton = UIButton(configuration: estilo)
        boton.addTarget(self, action: accion, for: .touchUpInside)
        return boton
    }

    private func crearBotonRapido(_ texto: String, icono: String, accion: Selector) -> UIButton {
        var estilo = UIButton.Configuration.plain()
        estilo.attributedTitle = textoDeBoton(texto, tamano: 15)
        estilo.image = UIImage(systemName: icono)
        estilo.imagePadding = 8
        estilo.baseForegroundColor = Tema.texto
        estilo.background.backgroundColor = Tema.relleno
        estilo.background.strokeColor = Tema.borde
        estilo.background.strokeWidth = 1
        estilo.background.cornerRadius = 14
        estilo.cornerStyle = .fixed

        let boton = UIButton(configuration: estilo)
        boton.isPointerInteractionEnabled = true
        boton.addTarget(self, action: accion, for: .touchUpInside)
        boton.heightAnchor.constraint(equalToConstant: 50).isActive = true
        return boton
    }

    private func crearSeparador() -> UIView {
        let label = UILabel()
        label.text = "O continúa con"
        label.textColor = Tema.textoSuave
        label.font = .systemFont(ofSize: 13)

        let izquierda = UIView()
        let derecha = UIView()
        for linea in [izquierda, derecha] {
            linea.backgroundColor = Tema.borde
            linea.heightAnchor.constraint(equalToConstant: 1).isActive = true
        }

        let fila = UIStackView(arrangedSubviews: [izquierda, label, derecha])
        fila.spacing = 12
        fila.alignment = .center
        izquierda.widthAnchor.constraint(equalTo: derecha.widthAnchor).isActive = true
        return fila
    }

    // MARK: Animación de entrada

    private func prepararAnimacion() {
        guard !UIAccessibility.isReduceMotionEnabled else {
            yaSeAnimo = true
            return
        }
        encabezado.alpha = 0
        encabezado.transform = CGAffineTransform(translationX: 0, y: -20)
        tarjeta.alpha = 0
        tarjeta.transform = CGAffineTransform(translationX: 0, y: 40)
    }

    private func animarEntrada() {
        guard !yaSeAnimo else { return }
        yaSeAnimo = true

        UIView.animate(withDuration: 0.6, delay: 0.05, options: .curveEaseOut) {
            self.encabezado.alpha = 1
            self.encabezado.transform = .identity
        }
        UIView.animate(
            withDuration: 0.8,
            delay: 0.15,
            usingSpringWithDamping: 0.85,
            initialSpringVelocity: 0,
            options: .allowUserInteraction
        ) {
            self.tarjeta.alpha = 1
            self.tarjeta.transform = .identity
        }
    }

    // MARK: Validación

    // Cada campo se empieza a revisar cuando sales de él, para no
    // marcar error mientras apenas escribes la primera letra.

    @objc private func usuarioTermino() {
        guard usuarioCampo.textField.text?.isEmpty == false else { return }
        revisarUsuario = true
        usuarioCambio()
    }

    @objc private func contrasenaTermino() {
        guard contrasenaCampo.textField.text?.isEmpty == false else { return }
        revisarContrasena = true
        contrasenaCambio()
    }

    @objc private func usuarioCambio() {
        guard revisarUsuario else { return }
        let texto = usuarioCampo.textField.text ?? ""
        usuarioCampo.mostrarError(ValidadorLogin.errorDeUsuario(texto))
    }

    @objc private func contrasenaCambio() {
        guard revisarContrasena else { return }
        let texto = contrasenaCampo.textField.text ?? ""
        contrasenaCampo.mostrarError(ValidadorLogin.errorDeContrasena(texto))
    }

    // MARK: Acciones

    @objc private func entrarTocado() {
        guard !entrarButton.cargando else { return }

        revisarUsuario = true
        revisarContrasena = true
        usuarioCambio()
        contrasenaCambio()

        let usuario = (usuarioCampo.textField.text ?? "")
            .trimmingCharacters(in: .whitespacesAndNewlines)
        let contrasena = contrasenaCampo.textField.text ?? ""

        guard ValidadorLogin.errorDeUsuario(usuario) == nil,
              ValidadorLogin.errorDeContrasena(contrasena) == nil else {
            UINotificationFeedbackGenerator().notificationOccurred(.error)
            return
        }

        cerrarTeclado()
        iniciarSesion(usuario: usuario)
    }

    /// Login de práctica: espera un momento y saluda.
    /// Aquí se conectará el servidor cuando haya cuentas reales.
    private func iniciarSesion(usuario: String) {
        entrarButton.cargando = true

        Task {
            try? await Task.sleep(nanoseconds: 1_500_000_000)
            entrarButton.cargando = false
            guardarUsuario(usuario)
            mostrarAviso(titulo: "¡Bienvenido!", mensaje: "Entraste como \(usuario)")
        }
    }

    /// Solo se guarda el usuario. La contraseña nunca se guarda aquí.
    private func guardarUsuario(_ usuario: String) {
        if recordarButton.isSelected {
            UserDefaults.standard.set(usuario, forKey: claveUsuario)
        } else {
            UserDefaults.standard.removeObject(forKey: claveUsuario)
        }
    }

    private func cargarUsuarioRecordado() {
        guard let usuario = UserDefaults.standard.string(forKey: claveUsuario) else { return }
        usuarioCampo.textField.text = usuario
        recordarButton.isSelected = true
    }

    @objc private func cerrarTeclado() {
        view.endEditing(true)
    }

    // Estas opciones todavía no tienen su pantalla
    @objc private func olvideTocado() { avisarProximamente("Recuperar contraseña") }
    @objc private func registroTocado() { avisarProximamente("Crear cuenta") }
    @objc private func googleTocado() { avisarProximamente("Entrar con Google") }
    @objc private func appleTocado() { avisarProximamente("Entrar con Apple") }

    private func avisarProximamente(_ opcion: String) {
        mostrarAviso(titulo: opcion, mensaje: "Esta opción estará disponible próximamente.")
    }

    private func mostrarAviso(titulo: String, mensaje: String) {
        let aviso = UIAlertController(title: titulo, message: mensaje, preferredStyle: .alert)
        aviso.addAction(UIAlertAction(title: "Aceptar", style: .default))
        present(aviso, animated: true)
    }
}

// MARK: - Teclado

extension ViewController: UITextFieldDelegate {

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField === usuarioCampo.textField {
            contrasenaCampo.textField.becomeFirstResponder()
        } else {
            entrarTocado()
        }
        return true
    }
}
