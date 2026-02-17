//
//  ViewController.swift
//  assignment_6
//
//  Created by Troy David on 2/17/26.
//

import UIKit

class ViewController: UIViewController {
    
    var USD_vlaue : Int = 1
    var Yen : Bool = true
    var Euro : Bool = true
    var AUD : Bool = true
    var CAD : Bool = true
    
    @IBOutlet weak var error_label: UILabel!
    @IBOutlet weak var USD_text_field: UITextField!
    @IBOutlet weak var Yen_switch: UISwitch!
    @IBOutlet weak var Euro_switch: UISwitch!
    @IBOutlet weak var AUD_switch: UISwitch!
    @IBOutlet weak var CAD_switch: UISwitch!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if (segue.identifier == "toCalcView") {
            let calcView = segue.destination as! CalculationViewController
            calcView.USD_vlaue = USD_vlaue
            calcView.Yen = Yen
            calcView.Euro = Euro
            calcView.AUD = AUD
            calcView.CAD = CAD
        }
    }
    
    @IBAction func USD_text_changed(_ sender: Any) {
        let tmp_value : Int? = Int(USD_text_field.text!)
        if (tmp_value != nil) {
            USD_vlaue = tmp_value!
            error_label.isHidden = true
        } else {
            error_label.isHidden = false
        }
    }
    @IBAction func Yen_toggled(_ sender: Any) {
        Yen = Yen_switch.isOn
    }
    @IBAction func Euro_toggled(_ sender: Any) {
        Euro = Euro_switch.isOn
    }
    @IBAction func AUD_toggled(_ sender: Any) {
        AUD = AUD_switch.isOn
    }
    @IBAction func CAD_toggled(_ sender: Any) {
        CAD = CAD_switch.isOn
    }
    @IBAction func CalcButtonPressed(_ sender: Any) {
        performSegue(withIdentifier: "toCalcView", sender: self)
    }
    

}

