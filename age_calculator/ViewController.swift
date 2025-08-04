//
//  ViewController.swift
//  age_calculator
//
//  Created by SDC-USER on 28/07/25.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var dateInput: UIDatePicker!
    @IBOutlet weak var age: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }


    @IBAction func onSubmit(_ sender: Any) {
        //Initialising calendar
        let calendar = Calendar.current
        
        // Date Components for dob
        let dobComponents = calendar.dateComponents([.year, .month,.day], from: dateInput.date)
        let y = dateInput.date
        
        // Date components for current date
        let currentDateComponents = calendar.dateComponents([.year, .month,.day], from: Date())
        
        
        let currentYear = currentDateComponents.year ?? 0
        let currentMonth = currentDateComponents.month ?? 0
        let currentDay = currentDateComponents.day ?? 0
        
        
        let dobYear = dobComponents.year ?? 0
        let dobMonth = dobComponents.month ?? 0
        let dobDay = dobComponents.day ?? 0
        
        // Calculating age
        var ageVal = currentYear - dobYear
        if(currentMonth < dobMonth){
            ageVal-=1
        } else if (currentMonth == dobMonth && currentDay < dobDay){
            ageVal-=1
        }
        age.text = String(ageVal)
    }
}

