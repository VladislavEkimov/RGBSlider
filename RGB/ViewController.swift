//
//  ViewController.swift
//  RGB
//
//  Created by Владислав on 15.01.2026.
//

import UIKit

final class ViewController: UIViewController {

    @IBOutlet var colorLabel: UIView!
    @IBOutlet var redSlider: UISlider!
    @IBOutlet var greenSlider: UISlider!
    @IBOutlet var blueSlider: UISlider!
    @IBOutlet var redLabel: UILabel!
    @IBOutlet var greenLabel: UILabel!
    @IBOutlet var blueLabel: UILabel!
    @IBOutlet var redValueLabel: UILabel!
    @IBOutlet var greenValueLabel: UILabel!
    @IBOutlet var blueValueLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        colorLabel.layer.cornerRadius = 10
        redSlider.value = 0.9
        greenSlider.value = 0.5
        blueSlider.value = 0.2
        redSliderAction()
        greenSliderAction()
        blueSliderAction()
        setupColorLabel()
    }

    @IBAction func sliderAction(_ sender: UISlider) {
        
        switch sender {
        case redSlider:
            redSliderAction()
        case greenSlider:
            greenSliderAction()
        case blueSlider:
            blueSliderAction()
        default:
            break
        }
        
        setupColorLabel()
    }
    
    private func redSliderAction() {
        let redColor: UIColor = UIColor(
            red: CGFloat(redSlider.value),
            green: 0,
            blue: 0,
            alpha: 1
        )
        redLabel.textColor = redColor
        redValueLabel.textColor = redColor
        redSlider.minimumTrackTintColor = redColor
        redValueLabel.text = String(format: "%.2f", redSlider.value)
    }
    
    private func greenSliderAction() {
        let greenColor: UIColor = UIColor(
            red: 0,
            green: CGFloat(greenSlider.value),
            blue: 0,
            alpha: 1
        )
        greenLabel.textColor = greenColor
        greenValueLabel.textColor = greenColor
        greenSlider.minimumTrackTintColor = greenColor
        greenValueLabel.text = String(format: "%.2f", greenSlider.value)
    }
    
    private func blueSliderAction() {
        let blueColor: UIColor = UIColor(
            red: 0,
            green: 0,
            blue: CGFloat(blueSlider.value),
            alpha: 1
        )
        blueLabel.textColor = blueColor
        blueValueLabel.textColor = blueColor
        blueSlider.minimumTrackTintColor = blueColor
        blueValueLabel.text = String(format: "%.2f", blueSlider.value)
    }
    
    private func setupColorLabel() {
        colorLabel.backgroundColor = UIColor(
            red: CGFloat(redSlider.value),
            green: CGFloat(greenSlider.value),
            blue: CGFloat(blueSlider.value),
            alpha: 1
        )
    }
    
}

