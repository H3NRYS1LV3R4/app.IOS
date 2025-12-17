import UIKit

struct Habitacion {
    let id: String
    let tipo: String
    let estado: String
    let imageNombre: String
}

class habitacionesListViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    @IBOutlet weak var tableView: UITableView!
    
    // Nuestros datos de prueba
    var rooms: [Habitacion] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tableView.dataSource = self
        tableView.delegate = self
        tableView.separatorStyle = .none
        loadData()
    }
    
    func loadData() {
        rooms = [
            Habitacion(id: "101", tipo: "Suite Matrimonial", estado: "disponible", imageNombre: "habitacion1"),
            Habitacion(id: "102", tipo: "Doble Deluxe", estado: "ocupado", imageNombre: "habitacion2"),
            Habitacion(id: "103", tipo: "Simple Estándar", estado: "limpieza", imageNombre: "habitacion3"),
            Habitacion(id: "201", tipo: "Penthouse", estado: "disponible", imageNombre: "habitacion4")
        ]
        
        // Recargamos la tabla para mostrar los datos
        tableView.reloadData()
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return rooms.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "RoomCell", for: indexPath) as? SButonesTableViewCell else {
            return UITableViewCell()
        }
        
        let room = rooms[indexPath.row]
        
        // Llenamos la celda con los datos
        cell.numeroHabitacionLabel.text = room.id
        //cell.tipoHabitacionLabel?.text = room.tipo // El '?' es por si no conectaste este label opcional
        
        // Ponemos la imagen (Asegúrate de tener imágenes con estos nombres en Assets, o usa un placeholder)
        // Si no tienes imágenes aún, usa una de sistema para probar:
        cell.imagenView.image = UIImage(named: room.imageNombre) ?? UIImage(systemName: "bed.double.fill")
        
        // Lógica visual básica para los botones según el estado actual
        updateButtonsVisuals(cell: cell, status: room.estado)
        
        return cell
        
    }
    func updateButtonsVisuals(cell: SButonesTableViewCell, status: String) {
            // Reseteamos opacidades
            cell.disponibleButton.alpha = 0.3
            cell.limpiezaButton.alpha = 0.3
            cell.ocupadoButton.alpha = 0.3
            
            // Iluminamos solo el activo (simple feedback visual)
            switch status {
            case "disponible":
                cell.disponibleButton.alpha = 1.0
                cell.disponibleButton.backgroundColor = .black // High fidelity: Negro sólido
            case "limpieza":
                cell.limpiezaButton.alpha = 1.0
            case "ocupado":
                cell.ocupadoButton.alpha = 1.0
            default:
                break
            }
        }
        
        // (Opcional) Altura de la fila. Si usas AutoLayout bien no es necesario, pero ayuda a forzar el tamaño.
        func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
            return 380 // Ajusta este número al tamaño de tu diseño en Storyboard
        }
}
