#ifndef LIGHTCONTROLLER_H
#define LIGHTCONTROLLER_H

#include <QObject>
#include <QQmlEngine>

class LightController : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON
public:
    explicit LightController(QObject *parent = nullptr);

signals:

private:
    struct Light{
        int brightness;
        int maxWatts;
    };
    QVector<Light> Lights = {{50,60},{100,20}};

};

#endif // LIGHTCONTROLLER_H
