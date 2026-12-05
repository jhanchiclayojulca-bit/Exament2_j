//
//  ListadoViewController.swift
//  NBA App
//

import UIKit

struct Partido {
    var nombreLocal: String
    var imagenLocal: String
    var puntosLocal: String
    var nombreVisitante: String
    var imagenVisitante: String
    var puntosVisitante: String
}

class ListadoViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    @IBOutlet weak var partidosTableView: UITableView!

    var partidos: [Partido] = [
        Partido(
            nombreLocal: "Toronto\nRaptors",
            imagenLocal: "toronto1",
            puntosLocal: "150",
            nombreVisitante: "Chicago\nBulls",
            imagenVisitante: "bulls",
            puntosVisitante: "123"
        ),
        Partido(
            nombreLocal: "Atlanta\nHawks",
            imagenLocal: "atlanta",
            puntosLocal: "150",
            nombreVisitante: "Milwaukee\nBucks",
            imagenVisitante: "milwaukke",
            puntosVisitante: "123"
        ),
        Partido(
            nombreLocal: "Orlando\nMagic",
            imagenLocal: "orlando2",
            puntosLocal: "150",
            nombreVisitante: "Dallas\nMavericks",
            imagenVisitante: "mavericks",
            puntosVisitante: "123"
        )
    ]

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "NBA"
        partidosTableView.dataSource = self
        partidosTableView.delegate = self
        partidosTableView.rowHeight = 190
        partidosTableView.tableFooterView = UIView()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return partidos.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: "partidoCell",
            for: indexPath
        ) as! PartidoTableViewCell

        let partido = partidos[indexPath.row]

        cell.tituloPartido.text = "Golden State Warriors"

        cell.imagenLocal.image = UIImage(named: partido.imagenLocal)
        cell.nombreLocal.text = partido.nombreLocal
        cell.puntosLocal.text = partido.puntosLocal

        cell.imagenVisitante.image = UIImage(named: partido.imagenVisitante)
        cell.nombreVisitante.text = partido.nombreVisitante
        cell.puntosVisitante.text = partido.puntosVisitante

        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }
}
