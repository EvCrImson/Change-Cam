#include "Qrcode.h"
#include <qrcodegencpp/qrcodegen.hpp>
#include "QDebug"

void QRCode::generate(const QString &text)
{
    qDebug() << "Texto recebido:" << text;

    using namespace qrcodegen;

    QrCode qr = QrCode::encodeText(
        text.toUtf8().constData(),
        QrCode::Ecc::MEDIUM
        );

    int size = qr.getSize();
    int scale = 8;
    int border = 4;

    QImage image(
        (size + border * 2) * scale,
        (size + border * 2) * scale,
        QImage::Format_RGB32
        );

    image.fill(Qt::white);

    for (int y = 0; y < size; ++y) {
        for (int x = 0; x < size; ++x) {
            if (qr.getModule(x, y)) {
                for (int dy = 0; dy < scale; ++dy) {
                    for (int dx = 0; dx < scale; ++dx) {
                        image.setPixel(
                            (x + border) * scale + dx,
                            (y + border) * scale + dy,
                            Qt::black
                            );
                    }
                }
            }
        }
    }

    m_image = image;

    emit imageChanged();
}