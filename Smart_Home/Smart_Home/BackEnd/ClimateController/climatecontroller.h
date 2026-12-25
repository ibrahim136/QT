#ifndef CLIMATECONTROLLER_H
#define CLIMATECONTROLLER_H

#include <QObject>
#include <QQmlEngine>

class climatecontroller : public QObject
{
    Q_OBJECT
    QML_ELEMENT
public:
    explicit climatecontroller(QObject *parent = nullptr);

signals:
};

#endif // CLIMATECONTROLLER_H
