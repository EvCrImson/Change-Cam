import QtQuick
import QtQuick.Controls
import QtMultimedia

ApplicationWindow {
    id: item1
    visible: true
    width: 800
    height: 600
    // title: "Change Cam"

    MediaDevices {
        id: devices

        onVideoInputsChanged: {
            if (videoInputs.length > 0 && cameraSelector.currentIndex < 0) {
                cameraSelector.currentIndex = 0
                selecionarCamera(0)
            }
        }
    }

    Camera {
        id: camera

        onErrorOccurred: function(error, errorString) {
            console.error("Erro na câmera:", error, errorString)
        }
    }

    CaptureSession {
        camera: camera
        videoOutput: cameraView
    }

    function selecionarCamera(index) {
        if (index < 0 || index >= devices.videoInputs.length)
            return

        camera.stop()

        camera.cameraDevice = devices.videoInputs[index]

        console.log(
            "Câmera selecionada:",
            devices.videoInputs[index].description
        )

        camera.start()
    }

    Image {
        id: qrimag
        x: 530
        y: 152
        width: 260
        height: 300
        source: qrCode.image
        fillMode: Image.PreserveAspectFit
    }

    Column {
        anchors.fill: parent
        anchors.margins: 10
        spacing: 10

        ComboBox {
            id: cameraSelector
            width: 300

            model: devices.videoInputs
            textRole: "description"

            onActivated: function(index) {
                selecionarCamera(index)
            }
        }

        VideoOutput {
            id: cameraView

            width: 500
            height: 480

            fillMode: VideoOutput.PreserveAspectFit
        }

        Label {
            text: devices.videoInputs.length > 0
                  ? "Câmeras encontradas: " + devices.videoInputs.length
                  : "Nenhuma câmera encontrada"
        }

        Button {
            id: button
            text: "Criar qrcode"

            Connections {
                target: button
                function onClicked() { console.log("test") }
            }
        }
    }


    Component.onCompleted: {
        console.log("Câmeras disponíveis:", devices.videoInputs.length)

        if (devices.videoInputs.length > 0) {
            cameraSelector.currentIndex = 0
            selecionarCamera(0)
        }
    }
}
