//
//  ImageCache.swift
//  iOS-boilerplate-code
//
//  Created by Umakant Patil on 24/11/25.
//

import UIKit

final class ImageCache {
    static let shared = ImageCache()
    
    private let cache: NSCache<NSString, UIImage>
    
    private init() {
        cache = NSCache<NSString, UIImage>()
        cache.countLimit = Constants.Cache.imageCacheCountLimit
        cache.totalCostLimit = Constants.Cache.imageCacheTotalCostLimit
    }
    
    func setImage(_ image: UIImage, forKey key: String) {
        let cost = Int(image.size.width * image.size.height * 4)
        cache.setObject(image, forKey: key as NSString, cost: cost)
    }
    
    func getImage(forKey key: String) -> UIImage? {
        return cache.object(forKey: key as NSString)
    }
    
    func removeImage(forKey key: String) {
        cache.removeObject(forKey: key as NSString)
    }
    
    func clearCache() {
        cache.removeAllObjects()
        Logger.info("Image cache cleared")
    }
}

extension UIImageView {
    func loadImage(from urlString: String, placeholder: UIImage? = nil) {
        if let cachedImage = ImageCache.shared.getImage(forKey: urlString) {
            self.image = cachedImage
            return
        }
        
        self.image = placeholder
        
        guard let url = URL(string: urlString) else {
            Logger.error("Invalid image URL: \(urlString)")
            return
        }
        
        Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                if let image = UIImage(data: data) {
                    ImageCache.shared.setImage(image, forKey: urlString)
                    await MainActor.run {
                        self.image = image
                    }
                }
            } catch {
                Logger.error("Failed to load image from URL: \(urlString)", error: error)
            }
        }
    }
}

