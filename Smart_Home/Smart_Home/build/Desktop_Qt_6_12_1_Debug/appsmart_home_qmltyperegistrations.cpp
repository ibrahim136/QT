/****************************************************************************
** Generated QML type registration code
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include <QtQml/qqml.h>
#include <QtQml/qqmlmoduleregistration.h>

#if __has_include(<climatecontroller.h>)
#  include <climatecontroller.h>
#endif
#if __has_include(<lightcontroller.h>)
#  include <lightcontroller.h>
#endif


#if !defined(QT_STATIC)
#define Q_QMLTYPE_EXPORT Q_DECL_EXPORT
#else
#define Q_QMLTYPE_EXPORT
#endif
Q_QMLTYPE_EXPORT void qml_register_types_Smart_Home()
{
    qmlRegisterModule("Smart_Home", 254, 0);
    QT_WARNING_PUSH QT_WARNING_DISABLE_DEPRECATED
    qmlRegisterTypesAndRevisions<Light>("Smart_Home", 254);
    qmlRegisterTypesAndRevisions<LightController>("Smart_Home", 254);
    qmlRegisterEnum<LightController::Light_Room>("LightController::Light_Room");
    qmlRegisterEnum<LightController::Mode>("LightController::Mode");
    qmlRegisterTypesAndRevisions<climatecontroller>("Smart_Home", 254);
    QT_WARNING_POP
    qmlRegisterModule("Smart_Home", 254, 254);
}

static const QQmlModuleRegistration smartHomeRegistration("Smart_Home", qml_register_types_Smart_Home);
