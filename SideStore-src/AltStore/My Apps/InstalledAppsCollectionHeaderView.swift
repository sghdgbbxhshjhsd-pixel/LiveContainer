//
//  InstalledAppsCollectionHeaderView.swift
//  AltStore
//
//  Created by Riley Testut on 3/9/20.
//  Copyright © 2020 Riley Testut. All rights reserved.
//

@preconcurrency import UIKit

final class InstalledAppsCollectionHeaderView: UICollectionReusableView
{
    let textLabel: UILabel
    let statusLabel: UILabel
    let button: UIButton

    override init(frame: CGRect)
    {
        self.textLabel = UILabel()
        self.textLabel.translatesAutoresizingMaskIntoConstraints = false
        self.textLabel.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        self.textLabel.accessibilityTraits.insert(.header)
        self.textLabel.setContentCompressionResistancePriority(.required, for: .horizontal)

        // Current Anisette server + latency, shown next to the active count.
        self.statusLabel = UILabel()
        self.statusLabel.translatesAutoresizingMaskIntoConstraints = false
        self.statusLabel.font = UIFont.systemFont(ofSize: 15, weight: .regular)
        self.statusLabel.textColor = .secondaryLabel
        self.statusLabel.isHidden = true
        self.statusLabel.lineBreakMode = .byTruncatingTail

        self.button = UIButton(type: .system)
        self.button.translatesAutoresizingMaskIntoConstraints = false
        self.button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        self.button.setContentCompressionResistancePriority(.required, for: .horizontal)

        super.init(frame: frame)

        self.addSubview(self.textLabel)
        self.addSubview(self.statusLabel)
        self.addSubview(self.button)

        NSLayoutConstraint.activate([self.textLabel.leadingAnchor.constraint(equalTo: self.layoutMarginsGuide.leadingAnchor),
                                     self.textLabel.bottomAnchor.constraint(equalTo: self.bottomAnchor)])

        NSLayoutConstraint.activate([self.statusLabel.leadingAnchor.constraint(equalTo: self.textLabel.trailingAnchor, constant: 14),
                                     self.statusLabel.firstBaselineAnchor.constraint(equalTo: self.textLabel.firstBaselineAnchor),
                                     self.statusLabel.trailingAnchor.constraint(lessThanOrEqualTo: self.button.leadingAnchor, constant: -8)])
        
        NSLayoutConstraint.activate([self.button.trailingAnchor.constraint(equalTo: self.layoutMarginsGuide.trailingAnchor),
                                     self.button.firstBaselineAnchor.constraint(equalTo: self.textLabel.firstBaselineAnchor)])
        
        self.preservesSuperviewLayoutMargins = true
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
