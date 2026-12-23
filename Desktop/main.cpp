#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QCoreApplication>
#include "Qrcode.h"
#include "QDebug"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    qDebug() << "Test";

    QRCode qrCode;

    QQmlApplicationEngine engine;

    engine.rootContext()->setContextProperty(
        "qrCode",
        &qrCode
        );

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() {
            QCoreApplication::exit(-1);
        },
        Qt::QueuedConnection
        );

    engine.loadFromModule("Desktop", "Main");

    return app.exec();
}