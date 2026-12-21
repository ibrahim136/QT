#include "lightcontroller.h"

LightController::LightController(QObject *parent)
    : QObject{parent}
{
    m_lights = {
        new Light(70, 40, this), new Light(30, 60, this),
        new Light(85, 15, this), new Light(50, 100, this),
        new Light(60, 25, this), new Light(20, 75, this),
        new Light(50, 50, this), new Light(20, 12, this),
        new Light(70, 60, this), new Light(40, 80, this),
        new Light(0, 20, this), new Light(0, 45, this)
    };

    for (const Light *light : m_lights) {
        connect(light, &Light::brightnessChanged, this, [this]() {
            emit totalPowerWattsChanged();
            emit noActiveLightsChanged();
        });
    }
    m_light_mode_settings = {
        {70, 30, 85, 50, 60, 20, 50, 20, 70, 40, 0, 0},
        {40, 20, 50, 20, 20, 0, 80, 40, 60, 20, 0, 0},
        {50, 65, 40, 30, 30, 50, 30, 40, 40, 30, 60, 80},
        {90, 85, 80, 70, 0, 15, 0, 0, 80, 60, 90, 100},
        {0, 10, 0, 0, 0, 15, 0, 10, 15, 0, 20, 30},
        {100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100, 100},
        {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0},
        {15, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}
    };

    m_mode_selected = Morning;

}

int LightController::totalPowerWatts() const
{
    double ret=0;
    for(const Light *light : m_lights)
    {
        ret+= (light->brightness()/100.0)*light->maxWatts();
    }
    return static_cast<int>(ret);
}

int LightController::noActiveLights() const
{
    int ret=0;
    for(const Light *light : m_lights)
    {
        if (light->brightness()>0){
            ret++;
        }
    }
    return ret;

}

QVector<Light *> LightController::lights() const
{
    return m_lights;
}

void LightController::mode(int index)
{
    if (index < 0 || index >= m_light_mode_settings.size())
        return;
    setModeSelected(static_cast<Mode>(index));
    for (int i = 0; i < m_lights.size(); ++i)
        m_lights[i]->setBrightness(m_light_mode_settings[index][i]);
}

void LightController::main_controller(int brightness)
{
    bool changed=false;
    for(Light *light : m_lights)
    {
        if (light->brightness()>0){
            light->setBrightness(brightness);
            changed=true;
        }
    }
    if (!changed){
        for(Light *light : m_lights)
        {

            light->setBrightness(brightness);
            changed=true;
        }
    }
}

void LightController::setModeSelected(Mode mode)
{
    if (m_mode_selected == mode)
        return;
    m_mode_selected = mode;
    emit modeSelectedChanged();
}

LightController::Mode LightController::modeSelected() const
{
    return m_mode_selected;
}





Light::Light(int brightness, int maxWatts, QObject *parent): m_brightness(brightness),
    m_maxWatts(maxWatts),QObject(parent){}

int Light::brightness() const
{
    return m_brightness;
}

int Light::maxWatts() const { return m_maxWatts; }
void Light::setBrightness(int value) {
    if (m_brightness == value)
        return;
    m_brightness = value; emit brightnessChanged();
}

