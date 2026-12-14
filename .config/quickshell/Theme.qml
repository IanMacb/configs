pragma Singleton
import QtQuick
import Quickshell

Singleton {
    // nord theme set
    property color grey000:   "#030910"
    property color grey00:    "#14161a"
    property color grey0:     "#2e3440"
    property color grey1:     "#3b4252"
    property color grey2:     "#434c5e"
    property color grey3:     "#4c566a"
    property color white1:    "#d8dee9"
    property color white2:    "#e5e9f0"
    property color white3:    "#eceff4"
    property color blue1:     "#8fbcbb"
    property color blue2:     "#88c0d0"
    property color blue3:     "#81a1c1"
    property color blue4:     "#5e81ac"
    property color red:       "#bf616a"
    property color orange:    "#d08770"
    property color yellow:    "#ebcb8b"
    property color green:     "#a3be8c"
    property color purple:    "#b48ead"

    // item colors
    property color barbg:"#cc000000"
    property color datecl: blue4
    property color timecl: blue2
    property color zonecl: green
    property color iconcl: white1 
    property color iconcautioncl: orange
    property color iconwarningcl: red
    property color icongoodcl: green
    property color iconmutedcl: grey3
  
    // font
    property font font: ({
                family: "Iosevka Nerd Font Propo",
                pointSize: 16,
                weight: Font.Medium
            })



    // layouts
    property int topBarHeight: 30
    property int sideBarWidth: 100
    // property int bottomBarHeight: 10
    property int cornerRadius: 2
    property int barMargin: 18
    property int iconWidth: 30
    property int iconSpacing: 14

    property int moduleWidth: 430
    property int moduleHeight: 250
}