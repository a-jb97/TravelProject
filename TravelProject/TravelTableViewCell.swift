//
//  TravelTableViewCell.swift
//  TravelProject
//
//  Created by 전민돌 on 1/13/26.
//

import UIKit
import Kingfisher

class TravelTableViewCell: UITableViewCell {
    static let identifier = "TravelTableViewCell"
    
    @IBOutlet var backgroundImageView: UIImageView!
    @IBOutlet var cityNameLabel: UILabel!
    @IBOutlet var cityExplainLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        
    }
    
    private func configUI(row: City) {
        backgroundImageView.kf.setImage(with: URL(string: row.city_image))
        cityNameLabel.text = "\(row.city_name) | \(row.city_english_name)"
        cityExplainLabel.text = row.city_explain
    }
}
