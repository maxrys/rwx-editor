
/* ################################################################## */
/* ### Copyright © 2026—2027 Maxim Rysevets. All rights reserved. ### */
/* ################################################################## */

import SwiftUI

struct ExtSettings: View {

    @Environment(\.colorScheme) private var colorScheme

    public var body: some View {
        VStack(spacing: 0) {

            ExtStatus()
                .padding(15)
                .frame(maxWidth: .infinity)

            if #available(macOS 13.0, *) {
                HStack(spacing: 0) {
                    ExtLaunchAtLogin()
                        .padding(12)
                }
                .frame(maxWidth: .infinity)
                .background(
                    self.colorScheme == .dark ?
                        Color.white.opacity(0.05) :
                        Color.black.opacity(0.05)
                )
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 15))
        .background(self.GroupBackground())
    }

    @ViewBuilder private func GroupBackground() -> some View {
        RoundedRectangle(cornerRadius: 15)
            .fill(Color.form.group)
            .overlayPolyfill {
                RoundedRectangle(cornerRadius: 15)
                    .stroke(
                        self.colorScheme == .dark ?
                            Color.black.opacity(1.0) :
                            Color.black.opacity(0.3),
                        lineWidth: 1
                    )
            }
    }

}



/* ############################################################# */
/* ########################## PREVIEW ########################## */
/* ############################################################# */

struct ExtSettings_Previews: PreviewProvider {
    static public var previews: some View {
        Previewer(padding: 20) {
            ExtSettings()
        }.frame(width: 350)
    }
}
