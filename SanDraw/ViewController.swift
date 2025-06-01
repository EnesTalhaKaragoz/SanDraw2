//
//  ViewController.swift
//  SanDraw
//
//  Created by Enes Talha Karagoz on 4.03.2025.
//

import UIKit
import FirebaseAuth

class ViewController: UIViewController {
    
    @IBOutlet weak var emailText: UITextField!
    
    @IBOutlet weak var passwordText: UITextField!
    
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let gestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
        view.addGestureRecognizer(gestureRecognizer)
    }
    
    // Hide Keyboard
    @objc func hideKeyboard() {
        self.view.endEditing(true)
    }
    
    // SignIn Clicked
    @IBAction func signInButton(_ sender: Any) {
        if emailText.text != "" && passwordText.text != ""  {
            Auth.auth().signIn(withEmail: emailText.text!, password: passwordText.text!) {
                (authdata, error) in
                if error != nil {
                    self.makeAlert(titleInput: "Error", messageInput: error!.localizedDescription)
                }else {
                    self.performSegue(withIdentifier: "toTabBarVC", sender: nil)
                }
            }
            
        } else{
            makeAlert(titleInput: "Error", messageInput: "Sign in feature is not implemented yet")
        }
    }
    
    //Create new account Segue
    @IBAction func createAccountButton(_ sender: Any) {
        performSegue(withIdentifier: "toNewAccountVC", sender: nil)
    }
    
    // Error Alert Function
    func makeAlert(titleInput: String, messageInput: String){
        let alert = UIAlertController(title: titleInput, message: messageInput, preferredStyle: UIAlertController.Style.alert)
        let okButton = UIAlertAction(title: "OK", style: UIAlertAction.Style.default, handler: nil)
        alert.addAction(okButton)
        present(alert, animated: true, completion: nil)
        
    }
    
}
