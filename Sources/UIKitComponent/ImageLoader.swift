//
//  ImageLoader.swift
//  UIKitComponent
//
//  Created by Ляйсан
//

import UIKit

public protocol ImageLoader {
    func fetchImage(for url: String, cacheKey: String) async throws -> UIImage
}
