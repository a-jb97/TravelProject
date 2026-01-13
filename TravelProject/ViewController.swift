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
    var filtered: Filter = .all
    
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
        cell.setHighlightedText(text: cell.cityNameLabel.text!, keyword: searchCityTextField.text!, targetLabel: cell.cityNameLabel)
        cell.setHighlightedText(text: cell.cityExplainLabel.text!, keyword: searchCityTextField.text!, targetLabel: cell.cityExplainLabel)
        
        return cell
    }
    
    // MARK: SegmentedControl로 국내, 해외 도시 필터링
    @IBAction func sortSegmentedControlTapped(_ sender: UISegmentedControl) {
        switch sender.selectedSegmentIndex {
        case 1:
            cityInfo = CityInfo().domesticCities
            filtered = .domestic
            cityTableView.reloadData()
        case 2:
            cityInfo = CityInfo().internationalCities
            filtered = .international
            cityTableView.reloadData()
        default:
            cityInfo = CityInfo().city
            filtered = .all
            cityTableView.reloadData()
        }
    }
    
    // MARK: 검색
    @IBAction func searchTextFieldEditingChanged(_ sender: UITextField) {
        searchLogic()
    }
    
    @IBAction func searchTextFieldDidEndOnExit(_ sender: UITextField) {
        searchLogic()
        
        view.endEditing(true)
    }
    
    @IBAction func tapGestureRecognizer(_ sender: UITapGestureRecognizer) {
        view.endEditing(true)
    }
    
    // MARK: 검색 로직
    private func searchLogic() {
        cityInfo = CityInfo().searchCity(keyword: searchCityTextField.text!.replacingOccurrences(of: " ", with: "")) // 공백 제거
        
        switch filtered {
        case .all:
            cityInfo = CityInfo().searchCity(keyword: searchCityTextField.text!.replacingOccurrences(of: " ", with: "")) // 공백 제거
        case .domestic:
            cityInfo = cityInfo.filter { $0.domestic_travel == true }
        case .international:
            cityInfo = cityInfo.filter { $0.domestic_travel == false }
        }
        
        cityTableView.reloadData()
    }
}
