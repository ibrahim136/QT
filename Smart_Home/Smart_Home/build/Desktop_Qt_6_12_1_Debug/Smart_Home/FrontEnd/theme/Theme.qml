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


    readonly property color sceneUnselectedBg:     "#111D2E"
    readonly property color sceneUnselectedBorder: "#233349"
    readonly property color sceneUnselectedAccent: "#B8C7D9"

    readonly property color morningAccent: "#F2B866"
    readonly property color morningBorder: "#B8843E"
    readonly property color morningStart:  "#382B1E"
    readonly property color morningEnd:    "#191E29"

    readonly property color focusAccent:   "#63B3ED"
    readonly property color focusBorder:   "#3B82B6"
    readonly property color focusStart:    "#16324A"
    readonly property color focusEnd:      "#111F30"

    readonly property color eveningAccent: "#EAB676"
    readonly property color eveningBorder: "#B0824B"
    readonly property color eveningStart:  "#362A22"
    readonly property color eveningEnd:    "#181D28"

    readonly property color hostingAccent: "#A594F9"
    readonly property color hostingBorder: "#7464C4"
    readonly property color hostingStart:  "#25294A"
    readonly property color hostingEnd:    "#141C2E"

    readonly property color bedtimeAccent: "#9FA8DA"
    readonly property color bedtimeBorder: "#6C76A8"
    readonly property color bedtimeStart:  "#202744"
    readonly property color bedtimeEnd:    "#131B2D"


    readonly property color allOnAccent:   "#EAB676"
    readonly property color allOnBorder:   "#B0824B"
    readonly property color allOnStart:    "#282936"
    readonly property color allOnEnd:      "#142236"

    readonly property color allOffAccent:  "#63B3ED"
    readonly property color allOffBorder:  "#2B6CB0"
    readonly property color allOffStart:   "#1B3B63"
    readonly property color allOffEnd:     "#13253D"


    readonly property color footerPowerText:   "#4EA1C4"
    readonly property color footerActiveDot:   "#22C55E"
    readonly property color footerInactiveDot: "#EF4444"
    readonly property color footerActiveText:  "#8B9BB4"
    readonly property color footerDivider:     "#1E2E45"


    readonly property color colorTempBarBg:     "#1E293B"
    readonly property color colorTempBarBorder: "#2A3A52"

    readonly property color colorTempInactiveText: "#94A3B8"
    readonly property color colorTempWarmBg:     "#4D3D24"
    readonly property color colorTempWarmBorder: "#B8863B"
    readonly property color colorTempWarmText:   "#F5E8D0"
    readonly property color colorTempNeutralBg:     "#3B4B61"
    readonly property color colorTempNeutralBorder: "#64748B"
    readonly property color colorTempNeutralText:   "#F8FAFC"
    readonly property color colorTempCoolBg:     "#2C4461"
    readonly property color colorTempCoolBorder: "#4A709E"
    readonly property color colorTempCoolText:   "#E0F2FE"

}