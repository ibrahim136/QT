#ifndef AUDIOPLAYER_H
#define AUDIOPLAYER_H

#include <QObject>
#include <QQmlEngine>
#include <QMediaPlayer>
#include <QAudioOutput>
#include <QImage>
#include <localplaylist.h>
class AudioPlayer : public QObject
{
    Q_OBJECT
    QML_ELEMENT


    //1. core properties
    Q_PROPERTY(bool playing READ playing NOTIFY playingChanged FINAL)
    Q_PROPERTY(qint64 position READ position WRITE setPosition NOTIFY positionChanged FINAL)
    Q_PROPERTY(qint64 duration READ duration NOTIFY durationChanged FINAL)


    //2. Audio Control properties
    Q_PROPERTY(bool muted READ muted WRITE setMuted NOTIFY mutedChanged FINAL)
    Q_PROPERTY(float volume READ volume WRITE setVolume NOTIFY volumeChanged FINAL)

    //3. Audio MetaData
    Q_PROPERTY(QString audioTitle READ audioTitle NOTIFY metaDataChanged FINAL)
    Q_PROPERTY(QString audioAuthor READ audioAuthor NOTIFY metaDataChanged FINAL)
    Q_PROPERTY(QString audioAlbum READ audioAlbum NOTIFY metaDataChanged FINAL)
    Q_PROPERTY(QString audioType READ audioType NOTIFY metaDataChanged FINAL)
    Q_PROPERTY(QString audioImage READ audioImage NOTIFY metaDataChanged FINAL)
    Q_PROPERTY(QString errorString READ errorString NOTIFY errorOccured FINAL)

    Q_PROPERTY(LocalPlaylist* local READ local CONSTANT)
    Q_PROPERTY(bool canGoNext READ canGoNext NOTIFY navigationChanged FINAL)
    Q_PROPERTY(bool canGoPrev READ canGoPrev NOTIFY navigationChanged FINAL)
public:
    explicit AudioPlayer(QObject *parent = nullptr);
    //------getters---------
    bool playing() const;
    qint64 position() const;
    qint64 duration() const;
    bool muted() const;
    float volume() const;
    QString audioTitle() const;
    QString audioAuthor() const;
    QString audioAlbum() const;
    QString audioType() const;
    QString audioImage() const;
    QString errorString() const;
    LocalPlaylist* local() const;
    bool canGoNext() const;
    bool canGoPrev() const;

    //----------setters-----------
    void setPosition(qint64 position_ms);
    void setMuted(bool muted_state);
    void setVolume(float volume_level);
    //----------- control methods----------
    Q_INVOKABLE void playpause();
    Q_INVOKABLE void stop();
    Q_INVOKABLE QString formattime(qint64 ms) const;

    Q_INVOKABLE void next();
    Q_INVOKABLE void prev();


signals:
    void playingChanged();
    void positionChanged();
    void durationChanged();
    void mutedChanged();
    void volumeChanged();
    void metaDataChanged();
    void errorOccured();

    void sourceChanged();
    void navigationChanged();

private:
    QMediaPlayer* m_mediaplayer;
    QAudioOutput* m_audioOutput;
    QString m_audioTitle,m_audioAuthor,m_audioAlbum,m_audioType,m_imgURL;
    QImage m_audioImg;
    QString m_errorString;

    LocalPlaylist* m_localPlaylist;
    PlaybackSource* m_active; //which active audio source now. init---> local
    bool m_playRequest=false;

    //helper functions
    void addSource(PlaybackSource* source);
    void load(PlaybackSource * source, const QUrl & url, PlaybackSource::Start start);
    void showErr(const QString & message);
    void clearMediaMetaData();
};

#endif // AUDIOPLAYER_H
