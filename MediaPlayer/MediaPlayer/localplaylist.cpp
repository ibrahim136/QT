#include "localplaylist.h"
#include <QDir>
LocalPlaylist::LocalPlaylist(QObject *parent)
    : PlaybackSource{parent}
{}

QStringList LocalPlaylist::getFiles() const
{
    return m_files;
}

int LocalPlaylist::getIndex() const
{
    return m_index;
}

void LocalPlaylist::loadFolder(const QString &folder_url)
{
    const QString localFolderPath= QUrl(folder_url).toLocalFile();
    qCDebug(mediaPlayer) << "loadFoler: " << folder_url << "--> " << localFolderPath;
    QDir dir(localFolderPath);
    if (dir.exists())
    {
        const QString errMessage = QString("Folder does not exits : %1").arg(localFolderPath);
        qCWarning(mediaPlayer) << errMessage;
        emit errorOccurred(errMessage);
        return;
    }
    const QStringList filters={"*.mp3","*.wav","*.m4a","*.acc",
                                 "*.ogg","*opus","*.flac","*.amr"};
    const QFileInfoList filteredAudioFiles = dir.entryInfoList(filters,QDir::Files);
    if(filteredAudioFiles.isEmpty())
    {
        const QString errMessage = QString("No Audio files found : %1").arg(localFolderPath);
        qCWarning(mediaPlayer) << errMessage;
        emit errorOccurred(errMessage);
        return;
    }
    m_files.clear();
    for(const QFileInfo &file:filteredAudioFiles)
    {
        m_files<<file.absoluteFilePath();
    }
    emit errorOccurred(QString()); //clear any old error
    emit filesChanged();
    emit navigationChanged();
    qCInfo(mediaPlayer) << "Loaded " << m_files.size() << "audio files from " << localFolderPath;
    moveTo(0,Start::Wait);
}

void LocalPlaylist::next()
{
    if (m_files.isEmpty())
    {
        qCWarning(mediaPlayer) << "next(): Playlist is Empty";
        emit errorOccurred(QString("Playlist is Empty"));
        return;
    }
    int nextIndex = (m_index+1)%m_files.size();
    qCInfo(mediaPlayer) << "next(): track " << m_index << " --> " << nextIndex << m_files[nextIndex];
    moveTo(nextIndex,Start::KeepUserChoice);
}

void LocalPlaylist::previous()
{
    if (m_files.isEmpty())
    {
        qCWarning(mediaPlayer) << "previous(): Playlist is Empty";
        emit errorOccurred(QString("Playlist is Empty"));
        return;
    }
    int prevIndex = (m_index-1+m_files.size())%m_files.size();
    qCInfo(mediaPlayer) << "next(): track " << m_index << " --> " << prevIndex << m_files[prevIndex];
    moveTo(prevIndex,Start::KeepUserChoice);
}

bool LocalPlaylist::canGoNext() const
{
    return m_files.isEmpty();
}

bool LocalPlaylist::canGoPrevious() const
{
    return m_files.isEmpty();
}

void LocalPlaylist::mediaStatusChanged(QMediaPlayer::MediaStatus status)
{
    if(status==QMediaPlayer::EndOfMedia)
    {
        next();
    }
    return;
}



QString LocalPlaylist::fallbackTitle() const
{
    if(m_index <0 || m_index>=m_files.size())
    {
        return QString();
    }
    return QFileInfo(m_files[m_index]).completeBaseName();

}

void LocalPlaylist::moveTo(int index, Start start)
{
    m_index = index;
    emit indexChanged();
    emit loadRequested(QUrl::fromLocalFile(m_files[m_index]),start);
}
