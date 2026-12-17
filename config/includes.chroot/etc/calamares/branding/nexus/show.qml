/* Nexus Linux - Calamares slideshow
 *
 * SPDX-License-Identifier: GPL-3.0-or-later
 *
 * Based on the Debian Calamares branding slideshow (GPL-3.0).
 */

import QtQuick 2.0;
import calamares.slideshow 1.0;

Presentation
{
    id: presentation

    Timer {
        interval: 20000
        repeat: true
        onTriggered: presentation.goToNextSlide()
    }

    Slide {
        Image {
            id: background1
            source: "/usr/share/icons/nexus-logo.png"
            width: 200; height: 200
            fillMode: Image.PreserveAspectFit
            anchors.centerIn: parent
        }
        Text {
            anchors.horizontalCenter: background1.horizontalCenter
            anchors.top: background1.bottom
            anchors.topMargin: 24
            text: qsTr("Bem-vindo ao Nexus Linux.<br/>" +
                  "A instalação é automatizada e deve estar pronta em poucos minutos.")
            wrapMode: Text.WordWrap
            width: 520
            horizontalAlignment: Text.Center
        }
    }
}
