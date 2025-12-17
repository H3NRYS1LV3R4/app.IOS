//
//  HomeViewController.swift
//  DAMII_ProyectoFinal
//
//  Created by Apple on 2/12/25.
//

import UIKit

class HomeViewController: UIViewController {
    
    var nombre : String? = ""

    @IBOutlet weak var nombreLabel: UILabel!
    @IBOutlet weak var basicTabBarItem: UITabBarItem!
    @IBOutlet weak var mediumTabBarItem: UITabBarItem!
    @IBOutlet weak var premiumTabBarItem: UITabBarItem!
    @IBOutlet weak var habitacionesListView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        reemplazarNombre()
    }
    
    func reemplazarNombre() {
        nombreLabel.text = nombre ?? ""
    }
    
    @IBAction func moreInfoButton(_ sender: UIButton) {
    }
    
    
}
