//
//  ViewController.swift
//  excuseGenerator
//
//  Created by pinki singh on 20/09/25.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var excuseTextLabel: UILabel!
    var isGenerating = false
    
    // MARK: Regular Excuses 
        let regularExcuses = [
            "My cat is having an existential crisis",
            "I need to water my imaginary plants",
            "My WiFi is allergic to this meeting",
            "I'm expecting a very important call from my future self",
            "My coffee machine filed a restraining order against me",
            "My productivity is socially distancing from me today",
            "I'm in a committed relationship with my bed right now",
            "My motivation called in sick",
            "I need to charge my social battery (it's at 0%)",
            "My brain has gone offline for maintenance",
            "I'm having technical difficulties with reality",
            "My common sense is in airplane mode",
            "My horoscope specifically warned against productivity today",
            "I'm practicing social distancing from responsibilities",
            "My inner child is throwing a tantrum",
            "I need to reorganize my sock drawer... alphabetically",
            "My laptop is having commitment issues",
            "I'm allergic to Mondays and it's contagious",
            "My creativity is in quarantine",
            "I need to update my procrastination skills"
        ]
        
        // MARK: - Emergency Excuses
        let emergencyExcuses = [
            "🚨 My house is being invaded by a very aggressive butterfly",
            "🚨 I just remembered I left my common sense at home",
            "🚨 My pet goldfish is having a mid-life crisis",
            "🚨 I'm allergic to Mondays and it's spreading to other days",
            "🚨 My imaginary friend needs therapy and I'm their emotional support human",
            "🚨 I have to attend an emergency meeting with my shadow",
            "🚨 My houseplants are plotting against me and I need to negotiate",
            "🚨 I'm expecting a very important delivery from my past self",
            "🚨 My reflection called in sick today",
            "🚨 I need to help my neighbor catch their runaway vacuum cleaner",
            "🚨 My coffee mug is experiencing an identity crisis",
            "🚨 I have to walk my pet rock because it's feeling depressed",
            "🚨 My WiFi password has gained sentience and is refusing to work",
            "🚨 I'm having an emergency meeting with my future self via time travel",
            "🚨 My desk lamp is giving me the silent treatment and I need to apologize"
        ]
           
        
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    
        excuseTextLabel.text = "Ready to escape any situation? 🎭"
    }

    @IBAction func generateButton(_ sender: UIButton) {
        
        let randomIndex = Int.random(in: 0...regularExcuses.count-1)

        
        // Instead of direct text assignment:
        typewriterEffect(text: self.regularExcuses[randomIndex], color: UIColor.magenta)
        
    }
    
    func typewriterEffect(text: String, color: UIColor) {
        excuseTextLabel.text = ""
        excuseTextLabel.textColor = color
        
        for (index, character) in text.enumerated() {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(index) * 0.05) {
                self.excuseTextLabel.text! += String(character)
            }
        }
    }
    
    @IBAction func emergencyExcuseButton(_ sender: UIButton) {
        
        let randomIndex = Int.random(in: 0...emergencyExcuses.count-1)
        
        let color = [UIColor.red, UIColor.blue, UIColor.green, UIColor.yellow, UIColor.orange, UIColor.purple, UIColor.brown, UIColor.magenta, UIColor.cyan, UIColor.lightGray, UIColor.black, UIColor.gray]
        
        UIView.animate(withDuration: 0.5, animations: {
            self.excuseTextLabel.alpha = 0.0  // Fade out
        }) { _ in
            self.excuseTextLabel.text = self.emergencyExcuses[randomIndex] // Change text
            self.excuseTextLabel.textColor = color.randomElement()!  // Change color
            UIView.animate(withDuration: 0.5) {
                self.excuseTextLabel.alpha = 1.0  // Fade in
            }
        }
    }
    
}

