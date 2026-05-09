import QtQuick 2.5;
import calamares.slideshow 1.0;

Presentation {
    id: presentation

    Timer {
        interval: 12000
        running: true
        repeat: true
        onTriggered: presentation.goToNextSlide()
    }

    // ─────────────────────────────────────────── Slide 1 — Bienvenida
    Slide {
        title: ""
        Image {
            id: logo
            source: "logo.png"
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 40
            width: 120
            height: 120
            fillMode: Image.PreserveAspectFit
            smooth: true
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: logo.bottom
            anchors.topMargin: 24
            text: "Bienvenido a TileMX"
            font.pixelSize: 28
            font.bold: true
            color: "#FFF8E1"
            horizontalAlignment: Text.AlignHCenter
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: logo.bottom
            anchors.topMargin: 60
            text: "Una distribución mexicana con Sway\nWayland puro · rápida · ligera"
            font.pixelSize: 15
            color: "#CE93D8"
            horizontalAlignment: Text.AlignHCenter
            lineHeight: 1.4
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 32
            text: "Basada en Debian Trixie"
            font.pixelSize: 12
            color: "#81D4FA"
            horizontalAlignment: Text.AlignHCenter
        }
    }

    // ─────────────────────────────────────────── Slide 2 — ¿Para quién?
    Slide {
        title: ""
        Text {
            id: forWhomTitle
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 40
            text: "¿Para quién es TileMX?"
            font.pixelSize: 26
            font.bold: true
            color: "#FFF8E1"
            horizontalAlignment: Text.AlignHCenter
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: forWhomTitle.bottom
            anchors.topMargin: 24
            anchors.left: parent.left
            anchors.leftMargin: 40
            anchors.right: parent.right
            anchors.rightMargin: 40
            text: "Hecha en México, pensada para quien hace.\n\n" +
                  "Si te cansa pelearte con el mouse, si pierdes\n" +
                  "tiempo arrastrando ventanas, si quieres que\n" +
                  "tu compu deje de estorbarte y te deje\n" +
                  "concentrarte en escribir, programar, leer\n" +
                  "o crear — TileMX es para ti."
            font.pixelSize: 14
            color: "#CE93D8"
            horizontalAlignment: Text.AlignHCenter
            lineHeight: 1.5
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 32
            text: "Tiling Wayland, sin distracciones.\nDel teclado al flujo, sin pasar por el ratón."
            font.pixelSize: 12
            color: "#F4A7B9"
            horizontalAlignment: Text.AlignHCenter
            lineHeight: 1.6
            font.italic: true
        }
    }

    // ─────────────────────────────────────────── Slide 3 — ¿Por qué Wayland?
    Slide {
        title: ""
        Text {
            id: waylandTitle
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 40
            text: "¿Por qué Wayland?"
            font.pixelSize: 26
            font.bold: true
            color: "#FFF8E1"
            horizontalAlignment: Text.AlignHCenter
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: waylandTitle.bottom
            anchors.topMargin: 24
            anchors.left: parent.left
            anchors.leftMargin: 40
            anchors.right: parent.right
            anchors.rightMargin: 40
            text: "Wayland es el reemplazo moderno de X11.\n\n" +
                  "· Renderizado fluido sin tearing\n" +
                  "· Aislamiento real entre aplicaciones\n" +
                  "· Mejor soporte HiDPI y multi-monitor\n" +
                  "· Menos código heredado, menos bugs\n" +
                  "· Animaciones aceleradas por GPU\n\n" +
                  "TileMX es 100% Wayland. Sin XWayland\n" +
                  "obligatorio, sin compromisos."
            font.pixelSize: 14
            color: "#CE93D8"
            horizontalAlignment: Text.AlignLeft
            lineHeight: 1.6
        }
    }

    // ─────────────────────────────────────────── Slide 4 — Características
    Slide {
        title: ""
        Text {
            id: featuresTitle
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 40
            text: "Hecho en México"
            font.pixelSize: 26
            font.bold: true
            color: "#FFF8E1"
            horizontalAlignment: Text.AlignHCenter
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: featuresTitle.bottom
            anchors.topMargin: 24
            anchors.left: parent.left
            anchors.leftMargin: 40
            anchors.right: parent.right
            anchors.rightMargin: 40
            text: "· Sway — gestor de ventanas tipo tiling\n" +
                  "· Teclado latinoamericano (latam)\n" +
                  "· Cifrado de disco LUKS2 con teclado la-latam1\n" +
                  "· Red iwd + systemd-networkd\n" +
                  "· Tema axolotl — identidad visual mexicana"
            font.pixelSize: 14
            color: "#CE93D8"
            horizontalAlignment: Text.AlignLeft
            lineHeight: 1.8
        }
    }

    // ─────────────────────────────────────────── Slide 5 — Instalación
    Slide {
        title: ""
        Text {
            id: installTitle
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 40
            text: "Instalación"
            font.pixelSize: 26
            font.bold: true
            color: "#FFF8E1"
            horizontalAlignment: Text.AlignHCenter
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: installTitle.bottom
            anchors.topMargin: 24
            anchors.left: parent.left
            anchors.leftMargin: 40
            anchors.right: parent.right
            anchors.rightMargin: 40
            text: "1. Selecciona idioma y distribución del teclado\n" +
                  "2. Elige el disco destino\n" +
                  "   (LUKS disponible para cifrado completo)\n" +
                  "3. Crea tu usuario\n" +
                  "4. Confirma e instala\n\n" +
                  "El instalador copiará el sistema en vivo\n" +
                  "al disco y configurará GRUB para arrancar."
            font.pixelSize: 13
            color: "#CE93D8"
            horizontalAlignment: Text.AlignLeft
            lineHeight: 1.7
        }
    }

    // ─────────────────────────────────────────── Slide 6 — Atajos
    Slide {
        title: ""
        Text {
            id: shortcutsTitle
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 40
            text: "Atajos esenciales"
            font.pixelSize: 26
            font.bold: true
            color: "#FFF8E1"
            horizontalAlignment: Text.AlignHCenter
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: shortcutsTitle.bottom
            anchors.topMargin: 24
            anchors.left: parent.left
            anchors.leftMargin: 40
            anchors.right: parent.right
            anchors.rightMargin: 40
            text: "⊞ Win + Enter    Terminal (foot)\n" +
                  "⊞ Win + D        Lanzador (fuzzel)\n" +
                  "⊞ Win + Q        Cerrar ventana\n" +
                  "⊞ Win + 1…0      Espacio de trabajo\n" +
                  "⊞ Win + Shift+X  Bloquear pantalla\n" +
                  "⊞ Win + Shift+E  Salir de Sway"
            font.family: "monospace"
            font.pixelSize: 13
            color: "#81D4FA"
            horizontalAlignment: Text.AlignLeft
            lineHeight: 1.9
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 32
            text: "Arranca sin gestor de sesión —\nautologin directo a Sway"
            font.pixelSize: 12
            color: "#F4A7B9"
            horizontalAlignment: Text.AlignHCenter
            lineHeight: 1.5
            font.italic: true
        }
    }
}
