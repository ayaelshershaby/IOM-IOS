//
//  Bundle+Language.swift
//  IOMiOS
//
//  Created by tmkn macpro on 29/01/2026.
//

import Foundation

private var bundleKey: UInt8 = 0

final class LanguageBundle: Bundle {
    override func localizedString(forKey key: String,
                                  value: String?,
                                  table tableName: String?) -> String {
        if let bundle = objc_getAssociatedObject(self, &bundleKey) as? Bundle {
            return bundle.localizedString(forKey: key, value: value, table: tableName)
        }
        return super.localizedString(forKey: key, value: value, table: tableName)
    }
}

extension Bundle {

    static func setLanguage(_ language: String) {
        let path = Bundle.main.path(forResource: language, ofType: "lproj")
        let value = path.flatMap(Bundle.init)

        objc_setAssociatedObject(
            Bundle.main,
            &bundleKey,
            value,
            .OBJC_ASSOCIATION_RETAIN_NONATOMIC
        )

        object_setClass(Bundle.main, LanguageBundle.self)
    }
}
