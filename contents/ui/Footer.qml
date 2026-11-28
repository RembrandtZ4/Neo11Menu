import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
import QtCore

import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.plasma.extras as PlasmaExtras

import org.kde.plasma.private.kicker 0.1 as Kicker
import org.kde.coreaddons 1.0 as KCoreAddons
import org.kde.plasma.private.shell

import org.kde.kwindowsystem
import org.kde.kquickcontrolsaddons

import org.kde.plasma.components as PlasmaComponents3


import org.kde.kirigami as Kirigami
import org.kde.plasma.private.sessions

RowLayout{

    spacing: Kirigami.Units.largeSpacing

    signal tabOut

    Keys.onTabPressed: event => {
        event.accepted = true;
        tabOut();
    }

    KCoreAddons.KUser {   id: kuser  }
    //Logic {   id: logic }

    SessionManagement {
        id: sessionManager
    }

    Item {
        implicitWidth: userInfoRow.implicitWidth
        implicitHeight: userInfoRow.implicitHeight
        Layout.alignment: Qt.AlignVCenter

        RowLayout {
            id: userInfoRow
            anchors.fill: parent

            Image {
                id: iconUser
                source: {
                    var faceUrl = kuser.faceIconUrl.toString()
                    if (faceUrl !== "") {
                        return faceUrl
                    }
                    return "file://usr/share/icons/breeze/apps/48/kuser.svg"
                }
                cache: false
                visible: source !== ""
                sourceSize.height: parent.height * 0.7
                sourceSize.width: parent.height * 0.7
                fillMode: Image.PreserveAspectFit
                Layout.alignment: Qt.AlignVCenter
                layer.enabled: true
            }

            PlasmaExtras.Heading {
                wrapMode: Text.NoWrap
                color: Kirigami.Theme.textColor
                level: 3
                font.bold: true
                text: qsTr(kuser.fullName)
            }
        }

        MouseArea {
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            onClicked: Qt.openUrlExternally("file:///usr/share/applications/kcm_users.desktop")
        }
    }


    PlasmaComponents3.ToolButton {
        MouseArea {
                cursorShape: Qt.PointingHandCursor
                anchors.fill: parent
                onClicked: Qt.openUrlExternally("file:///home/" + qsTr(kuser.loginName))
        }
        icon.width: 24
        icon.height: 24
        icon.name:  "user-home"
        
        Layout.leftMargin: 10
        // Eigenes Infofenster – der Plasma-Tooltip erscheint je nach Plasma-Stil weiß
        NeoToolTip {
            delay: 600
            text: i18n("Persönlicher Ordner")
        }
    }

    PlasmaComponents3.ToolButton {
        MouseArea {
            cursorShape: Qt.PointingHandCursor
            anchors.fill: parent
            onClicked: executable.exec(Plasmoid.configuration.settingsApp === 1
                                       ? "command -v neosettings >/dev/null && neosettings || systemsettings"
                                       : "systemsettings")
        }
        icon.width: 24
        icon.height: 24
        icon.name: "configure"
        Layout.leftMargin: 10
        // Eigenes Infofenster – der Plasma-Tooltip erscheint je nach Plasma-Stil weiß
        NeoToolTip {
            delay: 600
            text: Plasmoid.configuration.settingsApp === 1 ? i18n("Einstellungen") : i18n("Systemeinstellungen")
        }
    }

    Item{
        Layout.fillWidth: true
    }



    PlasmaComponents3.ToolButton {
            MouseArea {
                cursorShape: Qt.PointingHandCursor
                anchors.fill: parent
                onClicked: sessionManager.requestLogout()  
                }
        icon.width: 24
        icon.height: 24
        icon.name: "system-lock-screen"
        
        Layout.rightMargin: 10
        // Eigenes Infofenster – der Plasma-Tooltip erscheint je nach Plasma-Stil weiß
        NeoToolTip {
            delay: 600
            text: i18n("Abmelden")
        }
        visible: sessionManager.canLock
    }
    
    PlasmaComponents3.ToolButton {
            MouseArea {
                cursorShape: Qt.PointingHandCursor
                anchors.fill: parent
                onClicked: sessionManager.suspend()
                }
        icon.width: 24
        icon.height: 24
        icon.name:  "system-suspend"
        Layout.rightMargin: 10
        // Eigenes Infofenster – der Plasma-Tooltip erscheint je nach Plasma-Stil weiß
        NeoToolTip {
            delay: 600
            text: i18n("Energie sparen")
        }
        visible: sessionManager.canSuspend && Plasmoid.configuration.showSleepButton
    }

    PlasmaComponents3.ToolButton {
            MouseArea {
                cursorShape: Qt.PointingHandCursor
                anchors.fill: parent
                onClicked: sessionManager.requestReboot()
                }
        icon.width: 24
        icon.height: 24
        icon.name:  "system-reboot"
        Layout.rightMargin: 10
        // Eigenes Infofenster – der Plasma-Tooltip erscheint je nach Plasma-Stil weiß
        NeoToolTip {
            delay: 600
            text: i18n("Neu starten")
        }
        visible: sessionManager.canReboot && Plasmoid.configuration.showRestartButton
    }
    PlasmaComponents3.ToolButton {
            MouseArea {
                cursorShape: Qt.PointingHandCursor
                anchors.fill: parent
                onClicked: sessionManager.requestShutdown()
                }
        icon.width: 24
        icon.height: 24
        icon.name:  "system-shutdown"
        Layout.rightMargin: 10
        // Eigenes Infofenster – der Plasma-Tooltip erscheint je nach Plasma-Stil weiß
        NeoToolTip {
            delay: 600
            text: i18n("Herunterfahren")
        }
        visible: sessionManager.canShutdown && Plasmoid.configuration.showShutdownButton
    }

    
}
