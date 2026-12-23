#pragma once

#include <QObject>
#include <QImage>
#include <QQuickImageProvider>

class QRCode : public QObject
{
    Q_OBJECT

public:
    explicit QRCode(QObject *parent = nullptr);

    QImage image() const;

    Q_PROPERTY(QImage image READ image NOTIFY imageChanged)

    Q_INVOKABLE void generate(const QString &text);

signals:
    void imageChanged();

private:
    QImage m_image;
};