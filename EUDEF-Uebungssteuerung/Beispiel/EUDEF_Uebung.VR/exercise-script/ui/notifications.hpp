// Fragment für RscTitles. Eine eigene Ebene lässt fremde Missionsanzeigen bestehen.
class EUDEF_EX_Notice {
    idd = -1;
    duration = 1000000;
    fadeIn = 0;
    fadeOut = 0;
    movingEnable = 0;
    onLoad = "uiNamespace setVariable ['EUDEF_EX_display', _this select 0]";
    onUnload = "if ((_this select 0) isEqualTo (uiNamespace getVariable ['EUDEF_EX_display',displayNull])) then {uiNamespace setVariable ['EUDEF_EX_display',displayNull]}";
    class controls {
        class Title {
            idc = 7410;
            type = 0;
            style = 2;
            x = "safeZoneX + 0.1 * safeZoneW";
            y = "safeZoneY + 0.065 * safeZoneH";
            w = "0.8 * safeZoneW";
            h = "0.079 * safeZoneH";
            text = "";
            font = "RobotoCondensedBold";
            sizeEx = "0.052 * safeZoneH";
            colorBackground[] = {0.56,0.045,0.035,0.97};
            colorText[] = {1,1,1,1};
            shadow = 0;
        };
        class Detail: Title {
            idc = 7411;
            y = "safeZoneY + 0.144 * safeZoneH";
            h = "0.049 * safeZoneH";
            sizeEx = "0.028 * safeZoneH";
            font = "RobotoCondensed";
            colorBackground[] = {0.035,0.045,0.05,0.94};
        };
    };
};
