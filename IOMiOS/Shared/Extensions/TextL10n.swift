//
//  TextL10n.swift
//  IOMiOS
//
//  Created by tmkn macpro on 29/01/2026.
//

import SwiftUI

extension Text {
    init(l10n key: String) {
        self.init(LocalizedStringKey(key))
    }
}
