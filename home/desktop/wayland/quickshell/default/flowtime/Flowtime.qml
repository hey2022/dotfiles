import Quickshell
import Quickshell.Widgets
import QtQuick
import QtMultimedia
import Quickshell.Io

Scope {
    id: root

    readonly property string ticktickAccessToken: tokenFile.text().trim()
    property bool isTask: true
    property bool showTimer: true

    // Focus session shape (ms). Focus time is derived: end - start - pause.
    property double start: -1 // -1 = no session
    property double pausedAt: -1 // -1 = running (or no session)
    property double pause: 0
    property double adjust: 0 // scroll offset, baked on pause/resume
    property double now: Date.now()

    readonly property int displayTime: root.start === -1 ? 0 : Math.floor(root.shaped().focus / 1000)
    property int breakTime: 0

    readonly property real wheelSeconds: 60 / 120 // one minute per 120 unit wheel notch

    Variants {
        model: Quickshell.screens

        PanelWindow {
            visible: root.showTimer

            property var modelData
            property int margin: 5

            screen: modelData

            anchors {
                bottom: true
                right: true
            }

            margins {
                bottom: margin
                right: margin
            }

            color: "transparent"
            implicitHeight: rect.implicitHeight
            implicitWidth: rect.implicitWidth

            WrapperMouseArea {
                WrapperRectangle {
                    id: rect

                    anchors.centerIn: parent
                    radius: 10
                    margin: 5
                    color: "#c0000000"

                    border {
                        width: 1
                        color: {
                            if (root.isTask) {
                                return timer.running ? "#ff7287fd" : "#807287fd";
                            } else {
                                return timer.running ? "#ff8839ef" : "#808839ef";
                            }
                        }
                    }

                    Text {
                        id: timerDisplay

                        anchors.fill: parent
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter

                        color: "white"
                        font.pixelSize: 12

                        text: {
                            let time = root.isTask ? root.displayTime : root.breakTime;
                            let minutes = Math.trunc(time / 60);
                            let seconds = Math.abs(time) % 60;
                            return `${time < 0 ? "-" : ""}${String(Math.abs(minutes)).padStart(2, "0")}:${String(seconds).padStart(2, "0")}`;
                        }
                    }
                }

                acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton

                onClicked: mouse => {
                    switch (mouse.button) {
                    case Qt.LeftButton:
                        timer.running = !timer.running;
                        break;
                    case Qt.RightButton:
                        root.switchMode();
                        break;
                    case Qt.MiddleButton:
                        alarmSound.stop();
                        timer.running = false;

                        if (!root.isTask) {
                            root.breakTime = 0;
                        }

                        root.isTask = true;
                        root.resetFocusTime();
                        break;
                    }
                }

                onWheel: wheel => {
                    if (!root.isTask) {
                        root.breakTime += wheel.angleDelta.y * root.wheelSeconds;
                    } else {
                        root.scrollFocus(wheel.angleDelta.y * root.wheelSeconds * 1000);
                    }
                }
            }
        }
    }

    Timer {
        id: timer

        interval: 1000
        running: false
        repeat: true

        onRunningChanged: {
            if (root.isTask) {
                root.setFocusRunning(running);
            }
        }

        onTriggered: {
            if (root.isTask) {
                root.now = Date.now();
                return;
            }

            root.breakTime--;

            if (root.breakTime === 0) {
                alarmSound.play();
            }
        }
    }

    function switchMode() {
        alarmSound.stop();

        if (root.isTask) {
            root.now = Date.now();
            root.submitFocus();

            root.breakTime += Math.floor(root.displayTime / 5);
            root.resetFocusTime();
            root.isTask = false;
        } else {
            if (root.breakTime >= -10 && root.breakTime < 0) {
                root.breakTime = 0;
            }

            root.isTask = true;

            // Running can remain true across the mode switch.
            if (timer.running) {
                root.setFocusRunning(true);
            }
        }
    }

    SoundEffect {
        id: alarmSound
        source: "assets/alarm.wav"
    }

    IpcHandler {
        target: "flowtime"

        function toggle(): void {
            root.showTimer = !root.showTimer;
        }
    }

    FileView {
        id: stateFile
        path: Quickshell.statePath("flowtime.json")
        blockLoading: true
        printErrors: false
    }

    Timer {
        interval: 60 * 1000
        running: true
        repeat: true
        onTriggered: root.saveState()
    }

    Component.onCompleted: root.loadState()
    Component.onDestruction: root.saveState()

    function saveState() {
        stateFile.setText(JSON.stringify({
            savedAt: Date.now(),
            isTask: root.isTask,
            breakTime: root.breakTime,
            start: root.start,
            pausedAt: root.pausedAt,
            pause: root.pause,
            adjust: root.adjust
        }));
    }

    function loadState() {
        const text = stateFile.text();

        if (!text) {
            return;
        }

        let state;
        try {
            state = JSON.parse(text);
        } catch (e) {
            console.warn("Flowtime state is unreadable; starting fresh:", e);
            return;
        }

        root.isTask = state.isTask;
        root.breakTime = state.breakTime;
        root.start = state.start;
        root.pause = state.pause;
        root.adjust = state.adjust;

        if (state.start !== -1 && state.pausedAt === -1) {
            root.pausedAt = state.savedAt;
        } else {
            root.pausedAt = state.pausedAt;
        }

        root.now = Date.now();
    }

    FileView {
        id: tokenFile

        path: {
            const dir = Quickshell.env("CREDENTIALS_DIRECTORY");
            return dir ? `${dir}/ticktick-token` : "";
        }
    }

    // The session with the scroll adjustment applied. Positive adjust fills
    // pause first, then moves start back. Negative adjust adds pause while
    // running, and moves end back while paused.
    function shaped() {
        let start = root.start;
        let end = root.pausedAt === -1 ? root.now : root.pausedAt;
        let pause = root.pause;
        const adjust = root.adjust;

        if (adjust >= 0) {
            const fill = Math.min(adjust, pause);
            pause -= fill;
            start -= adjust - fill;
        } else if (root.pausedAt === -1) {
            pause -= adjust;
        } else {
            end += adjust;
        }

        return {
            start: start,
            end: end,
            pause: pause,
            focus: end - start - pause
        };
    }

    function commitAdjust() {
        if (root.start === -1) {
            return;
        }

        const session = root.shaped();
        root.start = session.start;
        root.pause = session.pause;

        if (root.pausedAt !== -1) {
            root.pausedAt = session.end;
        }

        root.adjust = 0;
    }

    function setFocusRunning(running) {
        root.now = Date.now();

        if (running) {
            if (root.start === -1) {
                root.start = root.now;
                root.pausedAt = -1;
                root.pause = 0;
                root.adjust = 0;
            } else if (root.pausedAt !== -1) {
                root.commitAdjust();
                root.pause += root.now - root.pausedAt;
                root.pausedAt = -1;
            }
        } else if (root.start !== -1 && root.pausedAt === -1) {
            root.commitAdjust();
            root.pausedAt = root.now;
        }
    }

    function scrollFocus(delta) {
        root.now = Date.now();

        if (root.start === -1) {
            if (delta <= 0) {
                return;
            }

            root.start = root.now;
            root.pausedAt = root.now;
            root.pause = 0;
            root.adjust = 0;
        }

        const end = root.pausedAt === -1 ? root.now : root.pausedAt;
        const baseFocus = end - root.start - root.pause;

        root.adjust = Math.max(-baseFocus, root.adjust + delta);
    }

    function resetFocusTime() {
        root.start = -1;
        root.pausedAt = -1;
        root.pause = 0;
        root.adjust = 0;
    }

    function ticktickTimestamp(milliseconds) {
        return new Date(milliseconds).toISOString().replace(/\.\d{3}Z$/, "+0000");
    }

    function submitFocus() {
        if (root.start === -1) {
            return;
        }

        const session = root.shaped();
        const duration = Math.floor(session.focus / 1000);

        if (duration <= 0) {
            return;
        }

        if (!root.ticktickAccessToken) {
            console.warn("TickTick access token is missing; focus was not uploaded");
            return;
        }

        const payload = {
            type: 1,
            startTime: root.ticktickTimestamp(session.start),
            endTime: root.ticktickTimestamp(session.end),
            duration: duration,
            pauseDuration: Math.floor(session.pause / 1000)
        };

        const xhr = new XMLHttpRequest();

        xhr.open("POST", "https://api.ticktick.com/open/v1/focus");
        xhr.setRequestHeader("Authorization", "Bearer " + root.ticktickAccessToken);
        xhr.setRequestHeader("Content-Type", "application/json");

        xhr.onreadystatechange = function () {
            if (xhr.readyState !== XMLHttpRequest.DONE) {
                return;
            }

            if (xhr.status >= 200 && xhr.status < 300) {
                console.log("TickTick focus recorded");
            } else {
                console.warn("TickTick focus upload failed:", xhr.status);
            }
        };

        xhr.send(JSON.stringify(payload));
    }
}
