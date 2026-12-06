import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.iconthemes as KIconThemes
import org.kde.kcmutils as KCM

KCM.SimpleKCM {
    property string cfg_icon
    property int cfg_iconSize
    property int cfg_columns
    property int cfg_rows
    property bool cfg_singleClick

    readonly property var sizes: [32, 48, 64, 96]

    Kirigami.FormLayout {
        QQC2.Button {
            Kirigami.FormData.label: i18n("Panel icon:")
            implicitWidth: Kirigami.Units.iconSizes.large + Kirigami.Units.largeSpacing * 2
            implicitHeight: implicitWidth
            icon.name: cfg_icon
            icon.width: Kirigami.Units.iconSizes.large
            icon.height: Kirigami.Units.iconSizes.large
            onClicked: iconDialog.open()

            KIconThemes.IconDialog {
                id: iconDialog
                onIconNameChanged: name => { if (name) cfg_icon = name }
            }
            QQC2.ToolTip.text: i18n("Click to choose a different icon")
            QQC2.ToolTip.visible: hovered
        }

        QQC2.ComboBox {
            Kirigami.FormData.label: i18n("App icon size:")
            model: sizes.map(s => i18n("%1 px", s))
            currentIndex: Math.max(0, sizes.indexOf(cfg_iconSize))
            onActivated: index => cfg_iconSize = sizes[index]
        }

        QQC2.SpinBox {
            Kirigami.FormData.label: i18n("Columns:")
            from: 2; to: 12
            value: cfg_columns
            onValueModified: cfg_columns = value
        }

        QQC2.SpinBox {
            Kirigami.FormData.label: i18n("Visible rows:")
            from: 1; to: 10
            value: cfg_rows
            onValueModified: cfg_rows = value
        }

        QQC2.CheckBox {
            Kirigami.FormData.label: i18n("Launch:")
            text: i18n("With a single click")
            checked: cfg_singleClick
            onToggled: cfg_singleClick = checked
        }
    }
}
