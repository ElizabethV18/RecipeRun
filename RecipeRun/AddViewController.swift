//
//  AddViewController.swift
//  RecipeRun
//
//  Created by Elizabet Vaca on 11/24/26.
//

import UIKit

class AddViewController:
    UIViewController {
    
    
    @IBOutlet weak var titleTextField: UITextField!
    
    @IBOutlet weak var cookTimeTextField: UITextField!
    
    @IBOutlet weak var servingsTextField: UITextField!
    
    @IBOutlet weak var ingredientsTextView: UITextView!
    
    @IBOutlet weak var instructionsTextView: UITextView!
    
    @IBAction func saveButtonTapped(_ sender: UIButton) {
        guard let title = titleTextField.text, !title.isEmpty
        else {print("Please enter a title")
            return
        }
        
        let cookTimeText = cookTimeTextField.text ?? "0"
        let servingsText = servingsTextField.text ?? "0"
        let ingredientsTextViewText = ingredientsTextView.text ?? "No ingredients"
        let instructionsTextViewText = instructionsTextView.text ?? "No instructions"
        
        let cookTime = Int(cookTimeText) ?? 0
        let servings = Int(servingsText) ?? 0
        
        let newRecipe = RecipeItem(title: title, cookTime: cookTime, servings: servings, ingredients: ingredientsTextViewText, instructions: instructionsTextViewText)
        
        
        RecipeManager.shared.saveRecipe(newRecipe)
        
        titleTextField.text = ""
        cookTimeTextField.text = ""
        servingsTextField.text = ""
        ingredientsTextView.text = ""
        instructionsTextView.text = ""
        
        self.tabBarController?.selectedIndex = 0
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
}
