import QtQuick
import QtQuick.Layouts
import QtMultimedia


Item{
    GridLayout {
        id: grid
        columns: width < 400 ? 1 : 2
        rowSpacing: 0
        columnSpacing: 0
        anchors.fill: parent

        Rectangle {

            CaptureSession {
                id: session
                camera: Camera {}
                videoOutput: cameraView
            }

            VideoOutput {
                id: cameraView
                anchors.fill: parent
                fillMode: VideoOutput.PreserveAspectFit
            }

            Component.onCompleted: {
                session.camera.start()
            }
        }
    }
}
