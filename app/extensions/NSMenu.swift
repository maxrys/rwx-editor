
/* ################################################################## */
/* ### Copyright © 2026—2027 Maxim Rysevets. All rights reserved. ### */
/* ################################################################## */

import AppKit

extension NSMenu {

    @objc func showWindowAbout() {
        AboutView.showWindowAbout(
            ThisApp.appDelegate
        )
    }

    static public var main: Self {

        let result = Self(
            title: "Main Menu"
        )

        /* MARK: App menu (About, Quit) */

        let appMenu = Self()

        let aboutItem = appMenu.addItem(
            withTitle: String(format: NSLocalizedString("About %@" , comment: ""), NSApplication.appNameLocalized),
            action: #selector(self.showWindowAbout),
            keyEquivalent: "")
        aboutItem.target = appMenu

        appMenu.addItem(
            NSMenuItem.separator()
        )

        appMenu.addItem(
            withTitle: String(format: NSLocalizedString("Quit %@" , comment: ""), NSApplication.appNameLocalized),
            action: #selector(NSApplication.terminate(_:)),
            keyEquivalent: "q"
        )

        let appMenuItem = NSMenuItem()
            appMenuItem.submenu = appMenu
        result.addItem(appMenuItem)

        return result
    }

}
