import QtQuick
import qs.services
import qs.modules.serp

// serp-skin settings: Виджеты — ParadiseOS's widgets wear the skin's look; adding / removing them is ParadiseOS's
SPage {
    title: "Виджеты"
    subtitle: "Что живёт на рабочем столе"

    SetRow {
        rowKey: "more"
        icon: "layers"
        title: "Виджеты рабочего стола"
        desc: "Твои виджеты ParadiseOS сами надевают облик Serpantinum; добавить или убрать — в настройках ParadiseOS"
        PillButton {
            icon: "external-link"
            label: "Открыть"
            onClicked: {
                Serp.settingsOpen = false;
                Shell.openSettings("widgets", "");
            }
        }
    }
}
