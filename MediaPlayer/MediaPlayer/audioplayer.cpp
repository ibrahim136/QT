#include "audioplayer.h"
#include <QLoggingCategory>
#include <QMediaMetaData>
#include <QBuffer>
Q_LOGGING_CATEGORY(mediaPlayer,"app.mediaPlayer")
AudioPlayer::AudioPlayer(QObject *parent)
    : QObject{parent}
{
    m_mediaplayer = new QMediaPlayer(this);
    m_audioOutput = new QAudioOutput(this);
    m_mediaplayer->setAudioOutput(m_audioOutput);
    m_audioOutput->setVolume(0.5);

    //Connect QMediaPlayer/QAudioPlayer signal with my own class's signal
    connect(m_mediaplayer,&QMediaPlayer::positionChanged,this,&AudioPlayer::positionChanged);
    connect(m_mediaplayer,&QMediaPlayer::durationChanged,this,&AudioPlayer::durationChanged);
    connect(m_mediaplayer,&QMediaPlayer::playingChanged,this,&AudioPlayer::playingChanged);
    connect(m_audioOutput,&QAudioOutput::mutedChanged,this,&AudioPlayer::mutedChanged);
    connect(m_audioOutput,&QAudioOutput::volumeChanged,this,&AudioPlayer::volumeChanged);

    connect(m_mediaplayer,&QMediaPlayer::positionChanged,this,[this](qint64 position){
        m_active->positionChanged(position);
    });
    connect(m_mediaplayer, &QMediaPlayer::mediaStatusChanged, this, [this](QMediaPlayer::MediaStatus status){
        m_active->mediaStatusChanged(status);
    });
    m_localPlaylist = new LocalPlaylist(this);
    m_active = m_localPlaylist;
    addSource(m_localPlaylist);
    // new source has next and prev limits
    connect(this,&AudioPlayer::sourceChanged,this,&AudioPlayer::navigationChanged);

    //Errors
    connect(m_mediaplayer,&QMediaPlayer::errorOccurred,this,[this](QMediaPlayer::Error err){
        switch(err){
        case QMediaPlayer::NoError:
            break;
        default :
            m_errorString=m_mediaplayer->errorString();
            m_active->mediaError(err,m_errorString);
            break;
        }

        return;
    });


    //metaData
    connect(m_mediaplayer,&QMediaPlayer::metaDataChanged,this,[this](){
        QMediaMetaData metaData=m_mediaplayer->metaData();
        m_audioTitle = metaData.stringValue(QMediaMetaData::Title);
        // if the title meta data not available
        if (m_audioTitle.isEmpty())
        {
            m_audioTitle=m_active->fallbackTitle();
        }
        m_audioAuthor = metaData.stringValue(QMediaMetaData::ContributingArtist);
        m_audioAlbum = metaData.stringValue(QMediaMetaData::AlbumTitle);
        m_audioType = metaData.stringValue(QMediaMetaData::Genre);
        m_audioImg = metaData.value(QMediaMetaData::CoverArtImage).value<QImage>();
        QByteArray pixelBytes;
        QBuffer buffer(&pixelBytes);
        m_audioImg.save(&buffer,"PNG");

        m_imgURL = m_audioImg.isNull() ? QString("") :
                       "data:image/png;base64," + QString::fromLatin1(pixelBytes.toBase64());
        emit metaDataChanged();
        qCDebug(mediaPlayer) << "Title  : " << m_audioTitle
                             << "Author : " << m_audioAuthor
                             << "Album  : " << m_audioAlbum
                             << "Genre  : " << m_audioType
                             << "Img    : " << m_audioImg
                             << " - image URL : " << m_imgURL;
    });

    // temp to be deleted
    //m_mediaplayer->setSource(QUrl::fromLocalFile("/home/ibrahim-haggag/Downloads/Bahaa Sultan - Ana Mosamem _ بهاء سلطان - أنا مصمم (320kbps).mp3"));

}

//------getters---------
bool AudioPlayer::playing() const
{
    return m_mediaplayer->isPlaying();
}

qint64 AudioPlayer::position() const
{
    return m_mediaplayer->position();
}

qint64 AudioPlayer::duration() const
{
    return m_mediaplayer->duration();
}

bool AudioPlayer::muted() const
{
    return m_audioOutput->isMuted();
}

float AudioPlayer::volume() const
{
    return m_audioOutput->volume();
}

QString AudioPlayer::audioTitle() const
{
    return m_audioTitle;
}

QString AudioPlayer::audioAuthor() const
{
    return m_audioAuthor;
}

QString AudioPlayer::audioAlbum() const
{
    return m_audioAlbum;
}

QString AudioPlayer::audioType() const
{
    return m_audioType;
}

QString AudioPlayer::audioImage() const
{
    return m_imgURL;
}

QString AudioPlayer::errorString() const
{
    return m_errorString;
}

LocalPlaylist* AudioPlayer::local() const
{
    return m_localPlaylist;
}

bool AudioPlayer::canGoNext() const
{
    return m_active->canGoNext();
}

bool AudioPlayer::canGoPrev() const
{
    return m_active->canGoPrevious();
}

//----------setters-----------
void AudioPlayer::setPosition(qint64 position_ms)
{
    if (position_ms<0 || position_ms>duration()){
        qCWarning(mediaPlayer)<<"Invalid Position: "
                               << position_ms << " - duration : " <<duration();
    }
    else{
        m_mediaplayer->setPosition(position_ms);
    }
    return;
}

void AudioPlayer::setMuted(bool muted_state)
{
    m_audioOutput->setMuted(muted_state);
    return;
}

void AudioPlayer::setVolume(float volume_level)
{
    m_audioOutput->setVolume( qBound(0.0f,volume_level,1.0f));
    return;
}

//-----------control methods----------
void AudioPlayer::playpause()
{

    if (playing())
    {
        m_playRequest = false;
        m_mediaplayer->pause();
    }
    else{
        m_playRequest = true;
        m_mediaplayer->play();
    }
    return;
}

void AudioPlayer::stop()
{
    m_active->stopped();
    m_playRequest = false;
    m_mediaplayer->stop();
}

QString AudioPlayer::formattime(qint64 ms) const
{
    int total_seconds=ms/1000;
    int hr = total_seconds/3600;
    int min=(total_seconds%3600)/60;
    int sec=total_seconds%60;
    QString ret;
    if (hr>0)
    {
        ret = QString("%1:%2:%3")
        .arg(hr,2,10,QChar('0'))
            .arg(min,2,10,QChar('0'))
            .arg(sec,2,10,QChar('0'));
    }
    else{
        ret = QString("%2:%3")
        .arg(min,2,10,QChar('0'))
            .arg(sec,2,10,QChar('0'));
    }
    return ret;
}

void AudioPlayer::next()
{
    m_active->next();
}

void AudioPlayer::prev()
{
    m_active->previous();

}


void AudioPlayer::addSource(PlaybackSource *source)
{
    // 1. connect loadReq with Src load
    connect(source,&PlaybackSource::loadRequested,this,
            [this,source](const QUrl & url,PlaybackSource::Start start){
                load(source,url,start);
            });
    connect(source,&PlaybackSource::stopRequested,this,
            [this](){m_mediaplayer->stop();});

    connect(source,&PlaybackSource::errorOccurred,this,&AudioPlayer::showErr);
    connect(source,&PlaybackSource::navigationChanged,this,
            [this,source](){
                if (m_active == source)
                {
                    emit navigationChanged();
                }
            });

}


// Source ask to play URL, becomes the active one
// switch to new audio source, clear any old data of old audio source
// load new url --> stop old track
// play now, wait,keep usr choice
void AudioPlayer::load(PlaybackSource *source, const QUrl &url, PlaybackSource::Start start)
{
    if(source!=m_active)
    {
        PlaybackSource* oldSrc = m_active;
        oldSrc->deactivate();
        emit sourceChanged();
    }
    clearMediaMetaData();
    m_mediaplayer->stop();
    // for radio disconnections handling
    if (m_mediaplayer->source() != url){
        m_mediaplayer->setSource(url);
    }
    m_mediaplayer->setSource(url);
    switch(start)
    {
    case PlaybackSource::Start::Now:
        m_playRequest = true;
        break;
    case PlaybackSource::Start::Wait:
        m_playRequest = false;
        break;
    default:
        break;
    }
    if (m_playRequest)
    {
        m_mediaplayer->play();
    }
}

void AudioPlayer::showErr(const QString &message)
{
    m_errorString = message;
    emit errorOccured();
}

void AudioPlayer::clearMediaMetaData()
{
    m_audioTitle.clear();
    m_audioAuthor.clear();
    m_audioAlbum.clear();
    m_audioType.clear();
    m_imgURL.clear();
    emit metaDataChanged();
}