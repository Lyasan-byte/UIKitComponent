//
//  HStackView.swift
//  UIKitComponent
//
//  Created by Ляйсан
//

import UIKit

public final class HStackView: UIStackView {
    public override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }

    public convenience init(
        spacing: CGFloat = 5,
        alignment: Alignment = .fill,
        distribution: Distribution = .fill,
        arrangedSubviews: [UIView] = []
    ) {
        self.init(frame: .zero)
        self.spacing = spacing
        self.alignment = alignment
        self.distribution = distribution
        arrangedSubviews.forEach { addArrangedSubview($0) }
    }
    
    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func configure() {
        translatesAutoresizingMaskIntoConstraints = false
        axis = .horizontal
    }
}
