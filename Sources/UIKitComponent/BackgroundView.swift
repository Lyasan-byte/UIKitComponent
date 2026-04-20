//
//  BackgroundView.swift
//  UIKitComponent
//
//  Created by Ляйсан
//

import UIKit

public final class BackgroundView: UIView {
    public override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }

    public convenience init(
        backgroundColor: UIColor = .white,
        cornerRadius: CGFloat = 35
    ) {
        self.init(frame: .zero)
        self.backgroundColor = backgroundColor
        self.layer.cornerRadius = cornerRadius
    }
    
    public required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func configure() {
        translatesAutoresizingMaskIntoConstraints = false
        clipsToBounds = true
        layer.cornerRadius = 35
        backgroundColor = .white
    }
}
