
/* ################################################################## */
/* ### Copyright © 2026—2027 Maxim Rysevets. All rights reserved. ### */
/* ################################################################## */

import SwiftUI

struct Bookmarks: View {

    @ObservedObject private var bookmarksState = BookmarksState()

    public var body: some View {
        VStack(spacing: 15) {

            Text(NSLocalizedString("Provided access to directories", comment: ""))
                .font(.system(size: 16, weight: .bold))
                .opacity(0.8)

            TableCustom(
                selection: .multiple(self.bookmarksState.getBinding(\.selectedRows)),
                windowID: ThisApp.WINDOW_MAIN_ID,
                bodyCellPadding: .init(top: 6, leading: 8, bottom: 6, trailing: 8),
                head: {
                    TableCustom_HeadCell(
                        size: .flexible(),
                        spacing: 1,
                        alignment: .leading
                    ) { Text(NSLocalizedString("Location path", comment: "")).font(.system(size: 11)) }
                },
                bodyAsArray:
                    self.bookmarksState.items.flatMap { item in [
                        AnyView(Text(item.path))
                    ]}
            )

            HStack(spacing: 10) {

                ButtonCustom(
                    NSLocalizedString("delete", comment: ""),
                    colorStyle: .common,
                    flexibility: .size(100),
                    onClick: self.onDeleteBookmark
                ).disabled(self.bookmarksState.selectedRows.isEmpty)

                Spacer()

                ButtonCustom(
                    NSLocalizedString("add allowed directories...", comment: ""),
                    colorStyle: .accent,
                    flexibility: .size(250)
                ) { self.onAddBookmark() }

            }

        }
        .onAppear {
            BookmarksModel.dump()
        }
        .onWinBecomeForeground { window in
            if (window.ID == ThisApp.WINDOW_MAIN_ID) {
                self.bookmarksState.reload()
            }
        }
    }

    public func onDeleteBookmark() {
        self.bookmarksState.delete(
            self.bookmarksState.selectedRowsToPaths
        )
    }

    public func onAddBookmark() {
        let openPanel = NSOpenPanel()
        openPanel.allowsMultipleSelection = true
        openPanel.canChooseFiles = false
        openPanel.canChooseDirectories = true
        openPanel.canCreateDirectories = false
        openPanel.prompt = NSLocalizedString(
            "select a directories to grant access", comment: ""
        )

        guard openPanel.runModal() == .OK else {
            return
        }

        self.bookmarksState.insert(
            items: openPanel.urls.reduce(into: [(path: String, data: Data)]()) { result, url in
                if let bookmark = BookmarkValue(from: url) {
                    if bookmark.startAccessing() {
                        result.append((path: url.path, bookmark.data))
                        bookmark.stopAccessing()
                    }
                }
            }
        )
    }

}



/* ############################################################# */
/* ########################## PREVIEW ########################## */
/* ############################################################# */

struct Bookmarks_Previews: PreviewProvider {
    static public var previews: some View {
        Previewer(padding: 20) {
            Bookmarks()
                .frame(width: 470, height: 200)
        }
    }
}
