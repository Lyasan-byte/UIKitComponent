//
//  ImageView.swift
//  UIKitComponent
//
//  Created by Ляйсан
//

import UIKit

public final class ImageView: UIImageView {
    private var task: Task<Void, Never>?
    private var currentUrl: String?
    
    private let defaulImageName = "defaultPhoto"
    
    public init(contentMode: UIView.ContentMode = .scaleAspectFill) {
        super.init(frame: .zero)
        
        self.image = defaultImageView(for: defaulImageName)
        translatesAutoresizingMaskIntoConstraints = false
        clipsToBounds = true
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    public func setImage(url: String, cacheKey: String, imageLoader: ImageLoader, defaultImage: String? = nil) {
        guard currentUrl != url else { return }
        
        currentUrl = url
        task?.cancel()
        
        task = Task { @MainActor [weak self] in
            guard let self else { return }
            
            if self.image == nil {
                if let defaultImage {
                    self.image = defaultImageView(for: defaultImage)
                } else {
                    self.image = self.defaultImageView(for: defaulImageName)
                }
            }
            
            do {
                let image = try await imageLoader.fetchImage(for: url, cacheKey: cacheKey)
                
                guard !Task.isCancelled else { return }
                guard self.currentUrl == url else { return }
                
                self.image = image
            } catch is CancellationError {
                return
            } catch {
                print("Error loading image: \(error)")
            }
        }
    }
    
    deinit {
        task?.cancel()
    }
    
    private func defaultImageView(for name: String) -> UIImage {
        UIImage(named: name, in: .module, compatibleWith: nil) ?? UIImage()
    }
}
