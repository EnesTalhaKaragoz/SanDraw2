//
//  NewAccountVC.swift
//  SanDraw
//
//  Created by Enes Talha Karagoz on 27.05.2025.
//

import UIKit
import FirebaseAuth
import FirebaseCore

class NewAccountVC: UIViewController {

    @IBOutlet weak var newEmailText: UITextField!
    
    
    @IBOutlet weak var newPasswordText: UITextField!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        let gestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
        view.addGestureRecognizer(gestureRecognizer)
    }
    @objc func hideKeyboard() {
        self.view.endEditing(true)
    }
    
    @IBAction func nextButtonClicked(_ sender: Any) {
        
        if newEmailText.text != "" && newPasswordText.text != "" {
            Auth.auth().createUser(withEmail: newEmailText.text!, password: newPasswordText.text!)
            {
                (authdata, error) in
                
                if error != nil {
                    self.makeAlert(titleInput: "Error", messageInput: error!.localizedDescription)
                    
                } else {
                    self.performSegue(withIdentifier: "toTabBarVCC", sender: nil)
                }
                
            }
            
        } else {
            makeAlert(titleInput: "Error", messageInput: "please fill all fields")
        }
    }
    
    
    @IBAction func backButtonClicked(_ sender: Any) {
        self.dismiss(animated: true , completion: nil)
    }
    
    func makeAlert(titleInput: String, messageInput: String) {
        let alert = UIAlertController(title: titleInput, message: messageInput, preferredStyle: .alert)
        let action = UIAlertAction(title: "OK", style: .default, handler: nil)
        alert.addAction(action)
        self.present(alert, animated: true, completion: nil)
    }
    
}
