//
//  ViewController.swift
//  Counter
//
//  Created by Илья Лобастов on 2.09.2025.
//


import UIKit

class ViewController: UIViewController {
    
   @IBOutlet private weak var textViewHistory: UITextView!
    @IBOutlet private weak var buttonRecount: UIButton!
    @IBOutlet private weak var buttonCountDown: UIButton!
    @IBOutlet private weak var labelCount: UILabel!
    private var count: Int = 0 {
          
        didSet {
            if count < 0 {
                count = 0
                
            }
        }
    }
    @IBOutlet private weak var buttonCount: UIButton!
    
    override func viewDidLoad() {
        textViewHistory.text = "История изменений:\n"
        labelCount.text = "Значение счётчика: \(count)"
        super.viewDidLoad()
        
    }
    
    @IBAction private func buttonRestartCount(_ sender: Any) {
        count = 0
        labelCount.text = "Значение счётчика: \(count)"
        addHistory("значение сброшено")
    }
    @IBAction private func buttonDidTap(_ sender: UIButton) {
        
        count += 1
        labelCount.text = "Значение счётчика: \(count)"
        addHistory("значение изменено нa + 1")
        
    }
    
    @IBAction private func buttonDidTapMinus(_ sender: UIButton) {
        if count == 0 {
            addHistory( "попытка уменьшить значение счётчика ниже 0")
            return
        }
        count -= 1
        labelCount.text = "Значение счётчика: \(count)"
        addHistory("значение изменено нa - 1")
       
    }
    
    private func addHistory(_ text: String) {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        let currentDate = Date()
        let formattedDate = dateFormatter.string(from: currentDate)
        textViewHistory.text += formattedDate + ": \(text)\n"
    }
    
}
