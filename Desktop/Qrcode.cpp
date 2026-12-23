#include "Qrcode.h"

QRCode::QRCode(QObject *parent)
    : QObject(parent)
{
}

QImage QRCode::image() const
{
    return m_image;
}