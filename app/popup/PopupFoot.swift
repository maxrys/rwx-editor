
/* ################################################################## */
/* ### Copyright © 2026—2027 Maxim Rysevets. All rights reserved. ### */
/* ################################################################## */

import SwiftUI

struct PopupFoot: View {

    @Environment(\.colorScheme) private var colorScheme
    @EnvironmentObject private var popupState: PopupState

    public var popup: Popup? = nil

    public var body: some View {
        HStack(spacing: 15) {

            ButtonCustom(
                NSLocalizedString("cancel", comment: ""),
                colorStyle: .common,
                flexibility: .infinity,
                onClick: self.onClickReset
            ).disabled(!self.popupState.isChanged || !self.popupState.isEditable)

            ButtonCustom(
                NSLocalizedString("apply", comment: ""),
                colorStyle: .accent,
                flexibility: .infinity,
                onClick: self.onClickApply
            ).disabled(!self.popupState.isChanged || !self.popupState.isEditable)

        }
        .padding(20)
        .frame(maxWidth: .infinity)
        .background(
            self.colorScheme == .dark ?
                Color.white.opacity(0.03) :
                Color.black.opacity(0.03)
        )
    }

    private func onClickReset() {
        self.popupState.resetToDefault()
    }

    private func onClickApply() {
        if (Features.onApply(self.popupState)) {
            self.popup?.refreshState()
        }
    }

}



/* ############################################################# */
/* ########################## PREVIEW ########################## */
/* ############################################################# */

struct PopupFoot_Previews: PreviewProvider {
    static public var previews: some View {
        Previewer(spacing: 0) {
            PopupFoot()
                .environmentObject(PopupState(URL(fileURLWithPath: "/private/etc/hosts"))!)
                .frame(width: Popup.FRAME_WIDTH)
        }
    }
}
