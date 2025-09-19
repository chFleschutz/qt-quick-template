import QtQuick
import QtQuick.Controls

Window {
	width: 1280
	height: 720
	visible: true
	title: qsTr("Hello World")
	color: "#121212"

	Image {
		source: "qrc:/giyu.jpg"
		anchors.centerIn: parent
		fillMode: Image.PreserveAspectFit
	}
}
