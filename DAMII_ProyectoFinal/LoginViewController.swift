//
//  LoginViewController.swift
//  DAMII_ProyectoFinal
//
//  Created by Apple on 2/12/25.
//

import UIKit

class LoginViewController: UIViewController {

    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func iniciarSesion(_ sender: UIButton) {
        guard let email = emailTextField.text, !email.isEmpty else {
            mostrarAlerta("Ingrese un correo")
            return
        }
        
        guard let password = passwordTextField.text, !password.isEmpty else {
            mostrarAlerta("Ingrese una contraseña")
            return
        }
        
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if (segue.identifier == "segueLogin"){
            if let destino = segue.destination as? HomeViewController{
                destino.nombre = "Eduardo"
            }
            // TODO: Implementar inicio de sesion con firebase y mandando el nombre al home, guardar el usuario en el cache y tener las alertas si es incorrecto o no registrado o error inesperado
        }
    }
    
    func mostrarAlerta(_ mensaje : String) {
        let alerta = UIAlertController(title: "Error de verificación", message: mensaje, preferredStyle: .alert)
        alerta.addAction(UIAlertAction(title: "Aceptar", style: .default, handler: nil))
        present(alerta, animated: true, completion: nil)
        return
    }
    
}
