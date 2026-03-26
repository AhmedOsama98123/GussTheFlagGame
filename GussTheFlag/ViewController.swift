//
//  ViewController.swift
//  GussTheFlag
//
//  Created by TaqieAllah on 25/03/2026.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var button1: UIButton!
    @IBOutlet weak var button2: UIButton!
    @IBOutlet weak var button3: UIButton!
    
    @IBOutlet weak var numberOfQuestions: UILabel!
    var countries = [String]()
    var score = 0
    var correctAnswer = 0
    var totalQuestion = 0
    var buttonTappedList : Int = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        //MARK: Setup button features
        countries += ["estonia","france","germany","italy","spain","us","uk"]
        button1.layer.borderWidth = 1
        button2.layer.borderWidth = 1
        button3.layer.borderWidth = 1
        button1.layer.borderColor = UIColor.lightGray.cgColor
        button2.layer.borderColor = UIColor.lightGray.cgColor
        button3.layer.borderColor = UIColor(red:1.0, green:0.6, blue:0.2, alpha: 1.0).cgColor
        askQuestion(action: nil)
        
    }
    
    
    func askQuestion (action : UIAlertAction! = nil) {
        countries.shuffle()
        correctAnswer = Int.random(in: 0...2)
        button1.setImage(UIImage(named: countries[0]), for: .normal)
        button2.setImage(UIImage(named: countries[1]), for: .normal)
        button3.setImage(UIImage(named: countries[2]), for: .normal)
        
        title = countries[correctAnswer].uppercased()
    }
    
    @IBAction func buttonTaped(_ sender: UIButton) {
        var title : String = ""
        var totalScore = 0
        if sender.tag == correctAnswer {
            
            title = "correct"
            score += 1
//            buttonTappedList = score
            totalScore += 1
            navigationItem.title = String(score)
            
            numberOfQuestions.text = navigationItem.title
        
        }else{
            title = " InCorrect"
//            buttonTappedList = score + 1
            score -= 1
          
        }
        
        //MARK: Reset the counter if the score < 0 "resest To zero again"
        if score < 0 {
            score = 0
        }
        let ac = UIAlertController(title:title, message:"yourscore is \(score)",preferredStyle: .actionSheet)
        
        ac.addAction(UIAlertAction(title: "Continue", style: .default, handler: askQuestion))
                     
        present(ac,animated: true)
        
        
        
        
}
    
    
    
    

}

