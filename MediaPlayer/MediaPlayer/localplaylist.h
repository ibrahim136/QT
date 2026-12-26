#ifndef LOCALPLAYLIST_H
#define LOCALPLAYLIST_H

#include <QObject>
#include <QQmlEngine>
#include <playbacksource.h>
class LocalPlaylist : public PlaybackSource
{
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Use player.local")
    Q_PROPERTY(QStringList files READ files NOTIFY filesChanged FINAL)
    Q_PROPERTY(int index READ index WRITE setIndex NOTIFY indexChanged FINAL)
public:
    explicit LocalPlaylist(QObject *parent = nullptr);
    //=====getters=====
    QStringList getFiles() const;
    int getIndex() const;
    // come from QML Folder Dialog : "file:///home/ibrahim-haggag....
    Q_INVOKABLE void loadFolder(const QString &folder_url);

    void next() override;
    void previous()override;
    bool canGoNext() const override;
    bool canGoPrevious() const override;
    void mediaStatusChanged(QMediaPlayer::MediaStatus status) override;
    QString fallbackTitle() const override;
signals:

    void filesChanged();
    void indexChanged();
private:
    QStringList m_files;
    int m_index=-1;
    void moveTo(int index,Start start);
};

#endif // LOCALPLAYLIST_H
