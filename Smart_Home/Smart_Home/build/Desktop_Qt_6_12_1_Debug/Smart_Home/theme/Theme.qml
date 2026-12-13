pragma Singleton
import QtQuick

QtObject {
    property real windowWidth: 1080
    property real windowHeight: 720
    readonly property real gap: Math.min(windowWidth, windowHeight) * 0.025

    readonly property color windowBackground: "#0B131E"
    readonly property color sidebarBackground: "#0D1623"
    readonly property color sidebarBorder: "#1B2738"
    readonly property color sidebarButtonActiveStart: "#1E3A5F"
    readonly property color sidebarButtonActiveEnd: "#132338"
    readonly property color sidebarButtonActiveBorder: "#38BDF8"

    readonly property color textPrimary: "#E2E8F0"
    readonly property color textSecondary: "#7B8898"
    readonly property color cardBackground: "#122031"
    readonly property color cardBorder: "#263449"

    readonly property color accentPrimary: "#38BDF8"
    readonly property color indicatorInactive: "#263449"


    readonly property color modeActiveStart: "#56389E"
    readonly property color modeActiveEnd: "#2F1F63"
    readonly property color modeActiveBorder: "#6D4CC2"

    // Morning Mode
    readonly property color morningActiveStart: "#452712"
    readonly property color morningActiveEnd: "#29181A"
    readonly property color morningActiveBorder: "#F59E0B"

    // Away Mode
    readonly property color awayActiveStart: "#12344D"
    readonly property color awayActiveEnd: "#152238"
    readonly property color awayActiveBorder: "#38BDF8"

    // Movie Mode
    readonly property color movieActiveStart: "#3B1E54"
    readonly property color movieActiveEnd: "#221738"
    readonly property color movieActiveBorder: "#A855F7"

    // Night Mode
    readonly property color nightActiveStart: "#1E2252"
    readonly property color nightActiveEnd: "#161B36"
    readonly property color nightActiveBorder: "#818CF8"


    readonly property color modeInactiveBackground: "#122031"
    readonly property color modeInactiveBorder: "#263449"
    readonly property color modeText: "#E2E8F0"

    readonly property color deviceCardStart: "#1E324B"
    readonly property color deviceCardEnd: "#17263B"
    readonly property color deviceCardBorder: "#263B59"

    readonly property color switchTrackOff: "#FFFFFF"
    readonly property color switchTrackOffBorder: "#CCCCCC"
    readonly property color switchThumb: "#FFFFFF"
    readonly property color switchThumbPressed: "#CCCCCC"
    readonly property color switchThumbBorderOff: "#999999"

    readonly property color switchThumbBorderOn: "#38BDF8"
    readonly property color switchThumbBorderOnPressed: "#0284C7"


    readonly property color sliderOffColor: "#475569"

    readonly property color gaugeclimateindicatorcolorInActive: "#1E2C42"
    readonly property color gaugeclimateindicatorcolorActive: "#38BDF8"

    readonly property color plus_minus_backgound_color: "#1C2A40"
    readonly property color plus_minus_icon_color: "#CBD5E1"


    readonly property color hvacBarBackground: "#1D2C42"
    readonly property color hvacBarBorder: "#1E2E45"
    readonly property color hvacStateSelectedBackground: "#38BDF8"
    readonly property color hvacStateSelectedText: "#0B1523"
    readonly property color hvacStateUnselectedText: "#8B9BB4"

    readonly property color hvacCoolColor: "#38BDF8"
    readonly property color hvacHeatColor: "#FB923C"
    readonly property color hvacAutoColor: "#A78BFA"
    readonly property color hvacOffColor:  "#64748B"

    readonly property color hvacCoolBorderColor: "#0284C7"
    readonly property color hvacHeatBorderColor: "#EA580C"
    readonly property color hvacAutoBorderColor: "#7C3AED"
    readonly property color hvacOffBorderColor:  "#475569"


    readonly property color hvacCoolStrong: "#0284C7"
    readonly property color hvacCoolSoft:   "#BAE6FD"

    readonly property color hvacHeatStrong: "#EA580C"
    readonly property color hvacHeatSoft:   "#FED7AA"

    readonly property color hvacAutoStrong: "#7C3AED"
    readonly property color hvacAutoSoft:   "#DDD6FE"

    readonly property color hvacOffStrong:  "#475569"
    readonly property color hvacOffSoft:    "#CBD5E1"


    readonly property color airQualityGood:      "#4ADE80"
    readonly property color airQualityModerate:  "#FACC15"
    readonly property color airQualitySensitive: "#FB923C"
    readonly property color airQualityUnhealthy: "#F87171"
    readonly property color airQualityVeryBad:   "#C084FC"
    readonly property color airQualityHazardous: "#F43F5E"


    readonly property color securityArmedText: "#22C55E"
    readonly property color securityArmedBg: "#15382E"
    readonly property color securityDisarmedText: "#EF4444"
    readonly property color securityDisarmedBg: "#381B22"
    readonly property color securityLiveBadge: "#EF4444"
    readonly property color securityCamTop: "#151D2B"
    readonly property color securityCamBottom: "#263042"
}