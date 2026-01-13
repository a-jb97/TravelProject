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
    
    // MARK: 검색 키워드에 해당하는 글자의 텍스트 컬러 변경
    func setHighlightedText(text: String, keyword: String, targetLabel: UILabel) {
        let attributedString = NSMutableAttributedString(string: text)
        
        guard !keyword.isEmpty else {
            targetLabel.text = text
            
            return
        }
        
        let nsText = text as NSString
        let range = nsText.range(of: keyword, options: .caseInsensitive)
        
        if range.location != NSNotFound {
            attributedString.addAttribute(.foregroundColor, value: UIColor.systemBlue, range: range)
        }
        
        targetLabel.attributedText = attributedString
    }
}
