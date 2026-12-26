/****************************************************************************
** Generated QML type registration code
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include <QtQml/qqml.h>
#include <QtQml/qqmlmoduleregistration.h>

#if __has_include(<audioplayer.h>)
#  include <audioplayer.h>
#endif
#if __has_include(<localplaylist.h>)
#  include <localplaylist.h>
#endif
#if __has_include(<playbacksource.h>)
#  include <playbacksource.h>
#endif


#if !defined(QT_STATIC)
#define Q_QMLTYPE_EXPORT Q_DECL_EXPORT
#else
#define Q_QMLTYPE_EXPORT
#endif
Q_QMLTYPE_EXPORT void qml_register_types_MediaPlayer()
{
    qmlRegisterModule("MediaPlayer", 254, 0);
    QT_WARNING_PUSH QT_WARNING_DISABLE_DEPRECATED
    qmlRegisterTypesAndRevisions<AudioPlayer>("MediaPlayer", 254);
    qmlRegisterTypesAndRevisions<LocalPlaylist>("MediaPlayer", 254);
    qmlRegisterTypesAndRevisions<PlaybackSource>("MediaPlayer", 254);
    qmlRegisterEnum<PlaybackSource::Start>("PlaybackSource::Start");
    QT_WARNING_POP
    qmlRegisterModule("MediaPlayer", 254, 254);
}

static const QQmlModuleRegistration mediaPlayerRegistration("MediaPlayer", qml_register_types_MediaPlayer);
