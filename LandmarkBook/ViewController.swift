//
//  ViewController.swift
//  LandmarkBook
//
//  Created by PC on 5.11.2025.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var tableView: UITableView!
    var landmarImages = [UIImage]()
    var landmarkNames = [String]()
    
    
    var choosenLandmarkName = ""
    var choosenLandmarkImage: UIImage!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // bu kisim da asagidaki fonksiyonlari calistirmak icin gerekli
        tableView.delegate = self
        tableView.dataSource = self
        
        
        landmarkNames.append("collesium")
        landmarkNames.append("eifel")
        landmarkNames.append("greatWall")
        landmarkNames.append("kizKulesi")
        landmarkNames.append("whiteHouse")
        
        
        landmarImages.append(UIImage(named: "collesium.jpg")!)
        landmarImages.append(UIImage(named: "eifel.jpg")!)
        landmarImages.append(UIImage(named: "greatWall.jpg")!)
        landmarImages.append(UIImage(named: "kizKulesi.jpg")!)
        landmarImages.append(UIImage(named: "whiteHouse.jpg")!)
    }

    // tableView kullanmak istiyorsak asagidaki 2 fonksiyonu kullanmak zorundayiz
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return landmarkNames.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell()
        var content = cell.defaultContentConfiguration()
        content.text = landmarkNames[indexPath.row]
        cell.contentConfiguration = content
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        choosenLandmarkName = landmarkNames[indexPath.row]
        choosenLandmarkImage = landmarImages[indexPath.row]
        performSegue(withIdentifier: "toDetailsVC", sender: nil)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "toDetailsVC" {
            let destinationVC = segue.destination as! detailsVC
            destinationVC.selectedLandmark = choosenLandmarkName
            destinationVC.selectedLandmarkImage = choosenLandmarkImage
            
        }
    }
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            self.landmarkNames.remove(at: indexPath.row)
            self.landmarImages.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .fade)
        }
    }
    
    
}

