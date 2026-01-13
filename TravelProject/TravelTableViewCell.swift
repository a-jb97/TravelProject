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
    
    func configUI(row: City) {
        backgroundImageView.backgroundColor = .systemBrown
        backgroundImageView.kf.setImage(with: URL(string: row.city_image))
        backgroundImageView.contentMode = .scaleAspectFill
        backgroundImageView.clipsToBounds = true
        backgroundImageView.layer.cornerRadius = 20
        backgroundImageView.layer.maskedCorners = CACornerMask(arrayLiteral: .layerMinXMinYCorner, .layerMaxXMaxYCorner)
        
        cityNameLabel.text = "\(row.city_name) | \(row.city_english_name)"
        
        cityExplainLabel.text = "  \(row.city_explain)"
        cityExplainLabel.clipsToBounds = true
        cityExplainLabel.layer.cornerRadius = 20
        cityExplainLabel.layer.maskedCorners = CACornerMask(arrayLiteral: .layerMaxXMaxYCorner)
    }
}
