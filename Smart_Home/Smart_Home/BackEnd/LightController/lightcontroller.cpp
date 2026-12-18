#include "lightcontroller.h"

LightController::LightController(QObject *parent)
    : QObject{parent}
{}

int LightController::totalPowerWatts() const
{
    double ret=0;
    for(const Light &x : Lights)
    {
        ret+= (x.brightness/100.0)*x.maxWatts;
    }
    return static_cast<int>(ret);
}
