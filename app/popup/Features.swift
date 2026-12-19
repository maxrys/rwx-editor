
/* ################################################################## */
/* ### Copyright © 2026—2027 Maxim Rysevets. All rights reserved. ### */
/* ################################################################## */

import os
import AppKit

final class Features {

    static public func onApply(_ state: PopupState) -> Bool {
        do {

            Logger.customLog("Popup onApply before" +
                " | url.path = \(state.info.url.path)" +
                " | perms = \(String(state.perms, radix: 8))" +
                " | owner = \(state.owner)" +
                " | group = \(state.group)"
            )

            if let validBookmark = BookmarkValue(searchValidBy: state.info.url), validBookmark.startAccessing() {
                try FileManager.default.setAttributes([
                    .posixPermissions     : state.perms,
                    .ownerAccountName     : state.owner,
                    .groupOwnerAccountName: state.group], ofItemAtPath: state.info.url.path)
                validBookmark.stopAccessing()
                MessageBox.insert(address: state.messageBoxAddress, .init(
                    type: .ok,
                    title: NSLocalizedString("completed successfully", comment: "")
                ))
                return true
            } else {
                throw NSError(
                    domain: "PopupDomain",
                    code: 1, userInfo: [
                        NSLocalizedDescriptionKey: NSLocalizedString("security bookmark for the directory is invalid", comment: "")
                    ]
                )
            }
        } catch let error as NSError {
            MessageBox.insert(address: state.messageBoxAddress, .init(
                type: .error,
                title: NSLocalizedString("completed unsuccessfully", comment: ""),
                description: error.localizedDescription
            ))
            return false
        }
    }

}
