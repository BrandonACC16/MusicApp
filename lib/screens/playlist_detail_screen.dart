import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/playlist.dart';
import '../providers/library_controller.dart';
import '../providers/player_controller.dart';
import '../widgets/song_tile.dart';
import '../widgets/mini_player.dart';
import '../theme/app_theme.dart';

class PlaylistDetailScreen extends StatefulWidget {
  final Playlist playlist;

  const PlaylistDetailScreen({super.key, required this.playlist});

  @override
  State<PlaylistDetailScreen> createState() => _PlaylistDetailScreenState();
}

class _PlaylistDetailScreenState extends State<PlaylistDetailScreen> {
  bool _isEditing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer2<LibraryController, PlayerController>(
        builder: (context, library, player, _) {
          final songs = library.getSongsForPlaylist(widget.playlist.id);

          return Stack(
            children: [
              CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  // Header con nombre de playlist
                  SliverAppBar(
                    expandedHeight: 250,
                    pinned: true,
                    backgroundColor: AppTheme.backgroundColor,
                    leading: IconButton(
                      icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    actions: [
                      if (songs.isNotEmpty)
                        IconButton(
                          icon: Icon(_isEditing ? Icons.check_rounded : Icons.edit_rounded,
                              color: _isEditing ? AppTheme.primaryColor : Colors.white),
                          onPressed: () => setState(() => _isEditing = !_isEditing),
                        ),
                    ],
                    flexibleSpace: FlexibleSpaceBar(
                      title: Text(
                        widget.playlist.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                      background: Stack(
                        fit: StackFit.expand,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  AppTheme.primaryColor.withValues(alpha: 0.3),
                                  AppTheme.backgroundColor,
                                ],
                              ),
                            ),
                          ),
                          const Center(
                            child: Icon(
                              Icons.music_note_rounded,
                              size: 100,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Botón de reproducir todo
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                      child: Row(
                        children: [
                          Text(
                            '${songs.length} canciones',
                            style: const TextStyle(color: Colors.grey, fontSize: 16),
                          ),
                          const Spacer(),
                          if (!_isEditing)
                            GestureDetector(
                              onTap: () {
                                if (songs.isNotEmpty) {
                                  player.playSong(songs, 0);
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                                decoration: BoxDecoration(
                                  color: AppTheme.primaryColor,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: const Row(
                                  children: [
                                    Icon(Icons.play_arrow_rounded, color: Colors.black),
                                    SizedBox(width: 8),
                                    Text(
                                      'Reproducir todo',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),

                  // Lista de canciones
                  if (songs.isEmpty)
                    const SliverFillRemaining(
                      child: Center(
                        child: Text(
                          'Esta playlist está vacía',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    )
                  else if (_isEditing)
                    SliverReorderableList(
                      itemCount: songs.length,
                      proxyDecorator: (child, index, animation) {
                        return AnimatedBuilder(
                          animation: animation,
                          builder: (BuildContext context, Widget? child) {
                            return Material(
                              elevation: 0,
                              color: Colors.transparent,
                              child: child,
                            );
                          },
                          child: child,
                        );
                      },
                      itemBuilder: (context, index) {
                        final song = songs[index];
                        return ReorderableDelayedDragStartListener(
                          key: ValueKey(song.id),
                          index: index,
                          child: SongTile(
                            song: song,
                            showFavoriteButton: false,
                            onTap: () {},
                            onRemove: () => library.removeSongFromPlaylist(widget.playlist.id, song.id),
                          ),
                        );
                      },
                      onReorder: (oldIndex, newIndex) {
                        library.reorderPlaylist(widget.playlist.id, oldIndex, newIndex);
                      },
                    )
                  else
                    SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final song = songs[index];
                          return SongTile(
                            song: song,
                            showFavoriteButton: true,
                            onTap: () => player.playSong(songs, index),
                            onRemove: () => library.removeSongFromPlaylist(widget.playlist.id, song.id),
                          );
                        },
                        childCount: songs.length,
                      ),
                    ),
                  const SliverToBoxAdapter(child: SizedBox(height: 120)),
                ],
              ),
              const Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: MiniPlayer(),
              ),
            ],
          );
        },
      ),
    );
  }
}
