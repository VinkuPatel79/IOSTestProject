//
//  ImageViewEx.swift
//  IOSRandomUserTestProject
//
//  Created by Apple on 06/02/26.
//

import Foundation
import UIKit

extension UIImageView {

    func loadImage(from urlString: String,placeholder: UIImage? = nil) {
        self.image = placeholder

        if let cachedImage = ImageCacheManager.shared.getImage(for: urlString) {
            self.image = cachedImage
            return
        }

        guard let url = URL(string: urlString) else { return }

        URLSession.shared.dataTask(with: url) { [weak self] data, _, error in
            guard let self = self,
                  let data = data,
                  let image = UIImage(data: data),
                  error == nil else { return }

            ImageCacheManager.shared.setImage(image, for: urlString)

            DispatchQueue.main.async {
                self.image = image
            }
        }.resume()
    }
}
