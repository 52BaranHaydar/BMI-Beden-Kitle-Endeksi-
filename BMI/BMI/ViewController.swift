//
//  ViewController.swift
//  BMI
//
//  Created by Baran on 28.12.2025.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var weight: UILabel!
    @IBOutlet weak var height: UILabel!
    
    @IBOutlet weak var weightSlider: UISlider!
    @IBOutlet weak var heightSlider: UISlider!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        setupUI()
        
    }
    
    func setupUI() {
        
        heightSlider.minimumValue = 1.0
        heightSlider.maximumValue = 2.5
        heightSlider.value = 1.75
        
        weightSlider.minimumValue = 30.0
        weightSlider.maximumValue = 150.0
        weightSlider.value = 70.0
        
        updateHeightLabel()
        updateWeightLabel()
        
        
    }
    
    @IBAction func heightSliderChanged(_ sender: Any) {
        updateHeightLabel()
    }
    
    @IBAction func weightSliderChanged(_ sender: Any) {
        updateWeightLabel()
    }
    

    @IBAction func hesaplamaTiklandi(_ sender: Any) {
        
        let height = heightSlider.value
        let weight = weightSlider.value
        
        let bmi = weight / (height * height)
        
        var resultMessage = ""
        
        if bmi < 18.5 {
            
            resultMessage = "Zayıf"
            
        } else if bmi < 24.9 {
            
            resultMessage = "Normal"
            
        } else if bmi < 29.9 {
            resultMessage = "Fazla Kilolu"
        } else{
            
            resultMessage = "Obez"
            
        }
        
        let alert = UIAlertController(title: "BMI Sonucumuz", message: "Deger: \(String(format: "%.1f",bmi))\nDurum \(resultMessage)", preferredStyle: .alert)
        let okButton = UIAlertAction(title: "Tamam", style: .default, handler: nil)
        alert.addAction(okButton)
        self.present(alert, animated: true, completion: nil)
    
    }
    
    func updateHeightLabel(){
        
        height.text = String(format: "%.2f m", heightSlider.value)
    }
    
    func updateWeightLabel(){
        
        weight.text = "\(Int(weightSlider.value)) kg"
    }
    
    
}

