//
//  LoginViewController.swift
//  NBA App
//

import UIKit

class LoginViewController: UIViewController {

    @IBOutlet weak var txtCorreo: UITextField!
    @IBOutlet weak var txtContrasena: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()

        txtCorreo.keyboardType = .emailAddress
        txtCorreo.autocapitalizationType = .none
        txtCorreo.autocorrectionType = .no
        txtCorreo.textContentType = .emailAddress

        txtContrasena.isSecureTextEntry = true
        txtContrasena.textContentType = .password
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }

    @IBAction func btnIngresar(_ sender: UIButton) {
        view.endEditing(true)

        let correo = (txtCorreo.text ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        let contrasena = txtContrasena.text ?? ""

        if correo.isEmpty || contrasena.isEmpty {
            mostrarAlerta(titulo: "Campos obligatorios", mensaje: "Ingresa tu correo y tu contraseña.")
            return
        }

        if !validarCorreo(correo) {
            mostrarAlerta(titulo: "Correo incorrecto", mensaje: "Ingresa un correo electrónico válido.")
            return
        }

        if contrasena.count < 6 {
            mostrarAlerta(titulo: "Contraseña incorrecta", mensaje: "La contraseña debe tener al menos 6 caracteres.")
            return
        }

        // Credenciales de prueba para la evaluación.
        if correo.lowercased() == "usuario@gmail.com" && contrasena == "123456" {
            performSegue(withIdentifier: "irInicio", sender: self)
        } else {
            mostrarAlerta(titulo: "Acceso denegado", mensaje: "El correo o la contraseña no son correctos.")
        }
    }

    @IBAction func btnRegistrar(_ sender: UIButton) {
        mostrarAlerta(
            titulo: "Registro",
            mensaje: "Para esta evaluación utiliza la cuenta de prueba que aparece en el proyecto."
        )
    }

    @IBAction func btnOlvidasteContrasena(_ sender: UIButton) {
        let correo = (txtCorreo.text ?? "").trimmingCharacters(in: .whitespacesAndNewlines)

        if correo.isEmpty || !validarCorreo(correo) {
            mostrarAlerta(titulo: "Recuperar contraseña", mensaje: "Primero ingresa un correo electrónico válido.")
        } else {
            mostrarAlerta(
                titulo: "Recuperar contraseña",
                mensaje: "La recuperación por correo no está incluida en el alcance de esta evaluación."
            )
        }
    }

    func validarCorreo(_ correo: String) -> Bool {
        let formatoCorreo = "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
        let predicado = NSPredicate(format: "SELF MATCHES %@", formatoCorreo)
        return predicado.evaluate(with: correo)
    }

    func mostrarAlerta(titulo: String, mensaje: String) {
        let alerta = UIAlertController(
            title: titulo,
            message: mensaje,
            preferredStyle: .alert
        )

        alerta.addAction(UIAlertAction(title: "Aceptar", style: .default))
        present(alerta, animated: true)
    }
}
