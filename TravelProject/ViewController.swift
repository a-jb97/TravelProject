//
//  ViewController.swift
//  TravelProject
//
//  Created by 전민돌 on 1/13/26.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    @IBOutlet var searchCityTextField: UITextField!
    @IBOutlet var sortSegmentedControl: UISegmentedControl!
    @IBOutlet var cityTableView: UITableView!
    
    var cityInfo = CityInfo().city
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setSearchTextField(textField: searchCityTextField)
        
        cityTableView.delegate = self
        cityTableView.dataSource = self
        
        let xib = UINib(nibName: TravelTableViewCell.identifier, bundle: nil)
        
        cityTableView.register(xib, forCellReuseIdentifier: TravelTableViewCell.identifier)
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return cityInfo.count
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 156
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: TravelTableViewCell.identifier, for: indexPath) as! TravelTableViewCell
        let row = cityInfo[indexPath.row]
        
        cell.configUI(row: row)
        
        return cell
    }
}
