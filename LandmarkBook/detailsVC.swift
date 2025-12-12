//
//  detailsVC.swift
//  LandmarkBook
//
//  Created by PC on 12.12.2025.
//

import UIKit

class detailsVC: UIViewController {

    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var landmarkLabel: UILabel!
    
    var selectedLandmark = ""
    var selectedLandmarkImage = UIImage()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        landmarkLabel.text = selectedLandmark
        imageView.image = selectedLandmarkImage
        
    
    }
}
