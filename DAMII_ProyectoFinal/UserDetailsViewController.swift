//
//  UserDetailsViewController.swift
//  DAMII_ProyectoFinal
//
//  Created by Apple on 2/12/25.
//

import UIKit

class UserDetailsViewController: UIViewController {
    
    var nombre : String? = ""
    var correo : String? = ""

    @IBOutlet weak var nombreLabel: UILabel!
    @IBOutlet weak var correoLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        mostrarDatos()
    }
    
    func mostrarDatos() {
        nombreLabel.text = nombre
        correoLabel.text = correo
    }
    

}
