//
//  TabBarVC.swift
//  SanDraw
//
//  Created by Enes Talha Karagoz on 28.05.2025.
//

import UIKit
import CoreImage
import CoreImage.CIFilterBuiltins

class TabBarVC: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate {

    
    @IBOutlet weak var imageView: UIImageView!
    
    @IBOutlet weak var uploadimageView: UIImageView!
    
    @IBOutlet weak var previewImageView: UIImageView!
    
    private var marblePosition: CGPoint = .zero
    private var marbleDirection: CGPoint = CGPoint(x: 1, y: 1)
    private var displayLink: CADisplayLink?
    private var processedImage: CIImage?
    private let context = CIContext()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        uploadimageView.isUserInteractionEnabled = true
        let gestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(imageTapped))
        uploadimageView.addGestureRecognizer(gestureRecognizer)
        
        // Setup preview image view
        previewImageView.contentMode = .scaleAspectFit
        previewImageView.backgroundColor = .lightGray
        
        // Do any additional setup after loading the view.
    }
    
    @objc func imageTapped() {
        let pickerController = UIImagePickerController()
        pickerController.delegate = self
        pickerController.sourceType = .photoLibrary
        present(pickerController, animated: true, completion: nil)
        
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let image = info[.originalImage] as? UIImage {
            uploadimageView.image = image
            // Reset preview and stop any ongoing animation
            stopMarbleAnimation()
            previewImageView.image = nil
        }
        self.dismiss(animated: true, completion: nil)
        
    }
   
  
    @IBAction func startButtonClicked(_ sender: Any) {
        guard let inputImage = uploadimageView.image else {
            showAlert(message: "Please select an image first")
            return
        }
        
        // Convert UIImage to CIImage
        guard let ciImage = CIImage(image: inputImage) else {
            showAlert(message: "Failed to process image")
            return
        }
        
        // Start the marble animation
        processedImage = ciImage
        startMarbleAnimation()
    }
    
    private func startMarbleAnimation() {
        // Stop any existing animation
        stopMarbleAnimation()
        
        // Reset marble position to center
        marblePosition = CGPoint(x: processedImage?.extent.width ?? 0 / 2,
                               y: processedImage?.extent.height ?? 0 / 2)
        
        // Create display link for smooth animation
        displayLink = CADisplayLink(target: self, selector: #selector(updateMarblePosition))
        displayLink?.add(to: .current, forMode: .default)
    }
    
    private func stopMarbleAnimation() {
        displayLink?.invalidate()
        displayLink = nil
    }
    
    @objc private func updateMarblePosition() {
        guard let ciImage = processedImage else { return }
        
        // Update marble position
        let speed: CGFloat = 5.0
        marblePosition.x += marbleDirection.x * speed
        marblePosition.y += marbleDirection.y * speed
        
        // Bounce off edges
        if marblePosition.x <= 0 || marblePosition.x >= ciImage.extent.width {
            marbleDirection.x *= -1
        }
        if marblePosition.y <= 0 || marblePosition.y >= ciImage.extent.height {
            marbleDirection.y *= -1
        }
        
        // Apply marble effect
        let filter = CIFilter.gaussianBlur()
        filter.inputImage = ciImage
        filter.radius = 10
        
        // Create circular mask at marble position
        let radialGradient = CIFilter.radialGradient()
        radialGradient.center = CIVector(x: marblePosition.x, y: marblePosition.y)
        radialGradient.radius0 = 20
        radialGradient.radius1 = 40
        radialGradient.color0 = CIColor(red: 1, green: 1, blue: 1, alpha: 0.8)
        radialGradient.color1 = CIColor(red: 0, green: 0, blue: 0, alpha: 0)
        
        guard let blurredImage = filter.outputImage,
              let maskImage = radialGradient.outputImage else { return }
        
        // Blend the original and blurred images using the mask
        let blendFilter = CIFilter.blendWithMask()
        blendFilter.inputImage = ciImage
        blendFilter.backgroundImage = blurredImage
        blendFilter.maskImage = maskImage
        
        if let outputImage = blendFilter.outputImage,
           let cgImage = context.createCGImage(outputImage, from: outputImage.extent) {
            previewImageView.image = UIImage(cgImage: cgImage)
        }
    }
    
    private func showAlert(message: String) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
