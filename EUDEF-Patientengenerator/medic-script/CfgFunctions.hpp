// Dieses Fragment genau einmal in class CfgFunctions einbinden.
class EUDEF_PG {
    tag = "EUDEF_PG";

    class Core {
        file = "medic-script\functions\core";
        class preInit { preInit = 1; };
        class postInit { postInit = 1; };
        class checkDependencies {};
        class findPatientAreas {};
        class registerTerminal {};
    };

    class Patient {
        file = "medic-script\functions\patient";
        class getAreas {};
        class getPatients {};
        class syncPatients {};
        class request {};
        class serverRequest {};
        class receiveResult {};
        class createPatient {};
        class getFreeSlot {};
        class removePatients {};
        class cleanupPatients {};
    };

    class Medical {
        file = "medic-script\functions\medical";
        class applyMedicalConfig {};
        class getMedicalState {};
        class resetMedicalState {};
    };

    class ace {
        file = "medic-script\functions\medical\ace";
        class applyWounds {};
        class checkWoundBleeding {};
    };

    class kat {
        file = "medic-script\functions\medical\kat";
        class applyKatState {};
        class setBloodVolume {};
        class setOxygen {};
    };

    class Monitor {
        file = "medic-script\functions\monitor";
        class protectPatient {};
        class monitorPatients {};
    };

    class Config {
        file = "medic-script\functions\config";
        class createPatientConfig {};
        class validateConfig {};
        class editInjury {};
        class setMedicalParameter {};
        class generateSimpleConfig {};
        class loadPreset {};
    };

    class UI {
        file = "medic-script\functions\ui";
        class uiOpen {};
        class uiCreateDisplay {};
        class uiPage {};
        class uiAction {};
        class uiSync {};
        class uiConfirm {};
        class uiResult {};
        class uiClose {};
    };

    class UIComponents {
        file = "medic-script\functions\ui\components";
        class uiControl {};
        class uiMessage {};
        class uiNumber {};
        class uiSummary {};
        class uiBody {};
        class uiInjury {};
        class uiVitals {};
    };

    class UITabs {
        file = "medic-script\functions\ui\tabs";
        class uiTabSimple {};
        class uiTabComplex {};
        class uiTabManagement {};
    };
};
