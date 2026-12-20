#ifndef LIGHTCONTROLLER_H
#define LIGHTCONTROLLER_H

#include <QObject>
#include <QQmlEngine>

class Light: public QObject{
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("craeted by LightController")
    Q_PROPERTY(int brightness READ brightness WRITE setBrightness NOTIFY brightnessChanged FINAL)
    Q_PROPERTY(int maxWatts READ maxWatts CONSTANT FINAL)
public:
    explicit Light(int brightness, int maxWatts, QObject *parent = nullptr);
    int brightness() const;
    int maxWatts() const;
    void setBrightness(int value);
signals:
    void brightnessChanged(void);

private:
    int m_brightness;
    int m_maxWatts;
};

class LightController : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON
    Q_PROPERTY(int totalPowerWatts READ totalPowerWatts NOTIFY totalPowerWattsChanged FINAL)
    Q_PROPERTY(int noActiveLights READ noActiveLights NOTIFY noActiveLightsChanged FINAL)
    Q_PROPERTY(QVector<Light*> lights READ lights CONSTANT FINAL)
    Q_PROPERTY(Mode mode_selected READ modeSelected WRITE setModeSelected NOTIFY modeSelectedChanged FINAL)
public:
    explicit LightController(QObject *parent = nullptr);
    int totalPowerWatts()const ;
    int noActiveLights() const;
    QVector<Light*> lights() const;
    Q_INVOKABLE void mode(int index);
    Q_INVOKABLE void main_controller(int brightness);

    enum Light_Room{
        LivingRoom=0,
        Kitchen=2,
        MasterBedroom=4,
        KidsBedroom=6,
        Bathroom=8,
        OutdoorPatio=10
    };
    enum Mode{
        Morning,
        Focus,
        Evening,
        Hosting,
        Bedtime,
        Allon,
        Alloff,
        Movie
    };
    Q_ENUM(Light_Room);
    Q_ENUM(Mode);
    Mode modeSelected() const;
    void setModeSelected(Mode mode);

signals:
    void totalPowerWattsChanged(void);
    void noActiveLightsChanged(void);
    void LightsChanged(void);
    void modeSelectedChanged();
private:
    QVector<QVector<int>> m_light_mode_settings;
    QVector<Light*> m_lights;
    Mode m_mode_selected;

};

#endif // LIGHTCONTROLLER_H
