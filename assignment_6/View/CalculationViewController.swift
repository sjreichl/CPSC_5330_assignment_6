//
//  CalculationViewController.swift
//  assignment_6
//
//  Created by Troy David on 2/17/26.
//

import UIKit

class CalculationViewController: UIViewController {
    
    var USD_vlaue : Int = 1
    var Yen : Bool = true
    var Euro : Bool = true
    var AUD : Bool = true
    var CAD : Bool = true
    
    @IBOutlet weak var USD_value_label: UILabel!
    @IBOutlet weak var Yen_value_label: UILabel!
    @IBOutlet weak var Euro_value_label: UILabel!
    @IBOutlet weak var AUD_value_label: UILabel!
    @IBOutlet weak var CAD_value_label: UILabel!
    
    @IBOutlet weak var Yen_StackView: UIStackView!
    @IBOutlet weak var Euro_StackView: UIStackView!
    @IBOutlet weak var AUD_StackView: UIStackView!
    @IBOutlet weak var CAD_StackView: UIStackView!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        USD_value_label.text = String(USD_vlaue)
        Yen_value_label.text = String(getUSDtoYen(Float(USD_vlaue)))
        Euro_value_label.text = String(getUSDtoEuro(Float(USD_vlaue)))
        AUD_value_label.text = String(getUSDtoAUD(Float(USD_vlaue)))
        CAD_value_label.text = String(getUSDtoCAD(Float(USD_vlaue)))
        
        Yen_StackView.isHidden = !Yen
        Euro_StackView.isHidden = !Euro
        AUD_StackView.isHidden = !AUD
        CAD_StackView.isHidden = !CAD
    }
}
