// Genau einmal innerhalb von CfgFunctions einbinden.
class EUDEF_EX {
    tag = "EUDEF_EX";
    class core {
        file = "exercise-script\functions\core";
        class preInit { preInit = 1; };
        class postInit { postInit = 1; };
        class checkDependencies {};
        class registerTerminal {};
        class now {};
    };
    class zones {
        file = "exercise-script\functions\zones";
        class discoverZones {};
        class getZones {};
        class getEntityZones {};
        class setZoneState {};
        class setZoneSetting {};
        class updateZones {};
    };
    class InstructorAccess {
        file = "exercise-script\functions\access";
        class setInstructor {};
        class isInstructor {};
    };
    class network {
        file = "exercise-script\functions\network";
        class request {};
        class serverRequest {};
        class receiveResult {};
        class publishState {};
        class receiveState {};
    };
    class simulation {
        file = "exercise-script\functions\simulation";
        class collectEntities {};
        class reconcileSimulation {};
    };
    class medical {
        file = "exercise-script\functions\medical";
        class reconcileProtection {};
        class healZonePlayers {};
        class applyMedicalAction {};
        class reportHeal {};
        class finishHeals {};
    };
    class ui {
        file = "exercise-script\functions\ui";
        class addTerminalActions {};
        class addSelfActions {};
        class buildZoneActions {};
        class updateNotification {};
        class showNotification {};
    };
};
