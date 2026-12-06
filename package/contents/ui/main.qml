/*
    SPDX-FileCopyrightText: 2026 aleksgain
    SPDX-License-Identifier: GPL-2.0-or-later
*/

import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.components as PlasmaComponents3
import org.kde.kirigami as Kirigami
import org.kde.plasma.private.kicker as Kicker

PlasmoidItem {
    id: root

    readonly property int appIconSize: Plasmoid.configuration.iconSize
    readonly property int cellW: Math.max(Kirigami.Units.gridUnit * 6, appIconSize + Kirigami.Units.gridUnit * 2)
    readonly property int cellH: appIconSize + Kirigami.Units.gridUnit * 3

    switchWidth: Kirigami.Units.gridUnit * 10
    switchHeight: Kirigami.Units.gridUnit * 10
    toolTipMainText: i18n("Applications")
    toolTipSubText: ""
    Plasmoid.icon: Plasmoid.configuration.icon

    // The same app list Plasma's launchers use: names, themed icons, kept
    // up to date automatically when apps are installed or removed.
    Kicker.RootModel {
        id: rootModel
        appletInterface: root
        autoPopulate: true
        flat: true
        sorted: true
        showSeparators: false
        showAllApps: true
        showRecentApps: false
        showRecentDocs: false
        showPowerSession: false
        showFavoritesPlaceholder: false
        appNameFormat: 0          // name only
    }
    // Row 0 of the root model is "All Applications": flat, sorted A–Z.
    readonly property var apps: rootModel.count > 0 ? rootModel.modelForRow(0) : null

    function launch(row) {
        root.apps.trigger(row, "", null)
        root.expanded = false
    }

    compactRepresentation: MouseArea {
        hoverEnabled: true
        onClicked: root.expanded = !root.expanded
        Kirigami.Icon {
            anchors.fill: parent
            source: Plasmoid.icon
            active: parent.containsMouse
        }
    }

    fullRepresentation: Item {
        Layout.minimumWidth: root.cellW * 3
        Layout.minimumHeight: root.cellH * 2
        Layout.preferredWidth: root.cellW * Plasmoid.configuration.columns + Kirigami.Units.gridUnit
        Layout.preferredHeight: root.cellH * Plasmoid.configuration.rows + Kirigami.Units.gridUnit

        QQC2.ScrollView {
            anchors.fill: parent
            QQC2.ScrollBar.horizontal.policy: QQC2.ScrollBar.AlwaysOff

            GridView {
                id: grid
                model: root.apps
                cellWidth: root.cellW
                cellHeight: root.cellH
                clip: true
                currentIndex: -1

                delegate: MouseArea {
                    id: cell
                    width: grid.cellWidth
                    height: grid.cellHeight
                    hoverEnabled: true
                    onClicked: if (Plasmoid.configuration.singleClick) root.launch(index)
                    onDoubleClicked: if (!Plasmoid.configuration.singleClick) root.launch(index)

                    Rectangle {
                        anchors.fill: parent
                        anchors.margins: Kirigami.Units.smallSpacing
                        radius: Kirigami.Units.cornerRadius
                        color: Kirigami.Theme.highlightColor
                        opacity: cell.containsMouse ? (cell.pressed ? 0.35 : 0.2) : 0
                    }

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: Kirigami.Units.smallSpacing * 2
                        spacing: Kirigami.Units.smallSpacing

                        Kirigami.Icon {
                            Layout.alignment: Qt.AlignHCenter
                            Layout.preferredWidth: root.appIconSize
                            Layout.preferredHeight: root.appIconSize
                            source: model.decoration
                        }
                        PlasmaComponents3.Label {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignTop
                            text: model.display
                            wrapMode: Text.Wrap
                            maximumLineCount: 2
                            elide: Text.ElideRight
                            textFormat: Text.PlainText
                        }
                    }
                }
            }
        }
    }
}
