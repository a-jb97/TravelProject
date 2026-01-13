//
//  TextField + Extension.swift
//  TravelProject
//
//  Created by 전민돌 on 1/13/26.
//

import UIKit

extension UIViewController {
    func setSearchTextField(textField: UITextField) {
        textField.layer.cornerRadius = 10
        
        let imageView = UIImageView(image: UIImage(systemName: "magnifyingglass"))
        imageView.tintColor = .lightGray
        imageView.contentMode = .scaleAspectFit
                
        let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 30, height: 20))
        imageView.frame = CGRect(x: 8, y: 0, width: 20, height: 20)
        containerView.addSubview(imageView)
                
        textField.leftView = containerView
        textField.leftViewMode = .always
    }
}
