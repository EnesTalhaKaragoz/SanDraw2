//
//  thirthTabBarVC.swift
//  SanDraw
//
//  Created by Enes Talha Karagoz on 28.05.2025.
//

import UIKit
import FirebaseAuth
import Firebase

class thirthTabBarVC: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
   
    @IBAction func logoutButtonClicked(_ sender: Any) {
        do {
            try Auth.auth().signOut()
            self.performSegue(withIdentifier: "toViewController", sender: nil)
        } catch {
            print("cikis yapilamadi")
        }
    }
    

}
