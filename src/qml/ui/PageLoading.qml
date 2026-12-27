// SPDX-License-Identifier: GPL-3.0-or-later
// What a page shows from the click until it is made: its place, in outline,
// and the word "Loading". It stands still: while anything moves, Qt gives
// the page being made only a small part of each frame.
import QtQuick

Item {
    id: loading

    Column {
        anchors.fill: parent
        anchors.margins: Theme.s8
        spacing: Theme.s6
        Text {
            text: i18nc("@info:status something is loading", "Loading")
            font: Theme.title
            color: Theme.text
        }
        Repeater {
            model: loading.visible ? Math.max(1, Math.floor((loading.height - 100) / 170)) : 0
            Row {
                spacing: Theme.s4
                Repeater {
                    model: Math.max(1, Math.floor((loading.width - 2 * Theme.s8) / 212))
                    Rectangle { width: 200; height: 150; radius: Theme.radiusCard; color: Theme.control }
                }
            }
        }
    }
}
