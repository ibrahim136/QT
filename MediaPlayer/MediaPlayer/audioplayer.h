#ifndef AUDIOPLAYER_H
#define AUDIOPLAYER_H

#include <QObject>
#include <QQmlEngine>
#include <QMediaPlayer>
#include <QAudioOutput>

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

    Q_PROPERTY(QString errorString READ errorString NOTIFY errorOccured FINAL)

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
    QString errorString() const;
    //----------setters-----------
    void setPosition(qint64 position_ms);
    void setMuted(bool muted_state);
    void setVolume(float volume_level);
    //----------- control methods----------
    Q_INVOKABLE void playpause();
    Q_INVOKABLE void stop();
    Q_INVOKABLE QString formattime(qint64 ms) const;



signals:
    void playingChanged();
    void positionChanged();
    void durationChanged();
    void mutedChanged();
    void volumeChanged();
    void metaDataChanged();
    void errorOccured();

private:
    QMediaPlayer* m_mediaplayer;
    QAudioOutput* m_audioOutput;
    QString m_audioTitle,m_audioAuthor,m_audioAlbum,m_audioType;
    QString m_errorString;
};

#endif // AUDIOPLAYER_H
