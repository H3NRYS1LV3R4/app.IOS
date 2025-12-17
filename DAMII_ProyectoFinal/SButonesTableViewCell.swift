//
//  SButonesTableViewCell.swift
//  DAMII_ProyectoFinal
//
//  Created by DAMII on 16/12/25.
//

import UIKit

class SButonesTableViewCell: UITableViewCell {
    
    
    @IBOutlet weak var contenedorView: UIView!
    
    
    @IBOutlet weak var imagenView: UIImageView!
    

    @IBOutlet weak var numeroHabitacionLabel: UILabel!
    
    
    @IBOutlet weak var disponibleButton: UIButton!
    
    @IBOutlet weak var limpiezaButton: UIButton!
    
    @IBOutlet weak var ocupadoButton: UIButton!
    
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    
    
    func setupDesign() {
        // 1. Tarjeta (Contenedor)
        // Usamos '?' por seguridad
        contenedorView?.layer.cornerRadius = 12
        contenedorView?.layer.shadowColor = UIColor.black.cgColor
        contenedorView?.layer.shadowOpacity = 0.15
        contenedorView?.layer.shadowOffset = CGSize(width: 0, height: 4)
        contenedorView?.layer.shadowRadius = 6
        
        // 2. Imagen
        imagenView?.layer.cornerRadius = 12
        imagenView?.layer.masksToBounds = true
        imagenView?.contentMode = .scaleAspectFill
        
        // 3. Estilo de los Botones (Hace que se vean los colores)
        styleButton(disponibleButton, color: .black, title: "DISPONIBLE")
        styleButton(limpiezaButton, color: .darkGray, title: "LIMPIEZA")
        styleButton(ocupadoButton, color: .white, title: "OCUPADO", hasBorder: true)
    }
    
    // Función auxiliar para pintar botones
    func styleButton(_ btn: UIButton?, color: UIColor, title: String, hasBorder: Bool = false) {
        guard let button = btn else { return }
        
        button.layer.cornerRadius = 8
        button.backgroundColor = color
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 10)
        
        if hasBorder {
            button.setTitleColor(.black, for: .normal)
            button.layer.borderWidth = 1
            button.layer.borderColor = UIColor.black.cgColor
        } else {
            button.setTitleColor(.white, for: .normal)
        }
    }
    
    
    @IBAction func disponible(_ sender: UIButton) {
    }
    
    @IBAction func limpieza(_ sender: UIButton) {
    }
    
    @IBAction func ocupado(_ sender: UIButton) {
    }
    
    
}
