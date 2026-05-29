import 'dart:ui';
import 'package:flutter/material.dart' hide RepeatMode;
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../providers/player_controller.dart';
import '../providers/library_controller.dart';
import '../theme/app_theme.dart';

class PlayerScreen extends StatelessWidget {
  const PlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Consumer2<PlayerController, LibraryController>(
        builder: (context, player, library, _) {
          if (!player.hasSongActive) return const SizedBox.shrink();
          final song = player.currentSong!;
          final isFav = library.isFavorite(song.id);

          return Stack(
            children: [
              // Fondo difuminado de la portada
              Positioned.fill(
                child: song.imageUrl.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: song.imageUrl,
                        fit: BoxFit.cover,
                      )
                    : Container(color: AppTheme.backgroundColor),
              ),
              Positioned.fill(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
                  child: Container(
                    color: Colors.black.withValues(alpha: 0.5),
                  ),
                ),
              ),

              // Contenido
              SafeArea(
                child: Column(
                  children: [
                    // AppBar simulado
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.expand_more_rounded, size: 32),
                            onPressed: () => Navigator.pop(context),
                          ),
                          Column(
                            children: [
                              Text(
                                'REPRODUCIENDO DESDE',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.white.withValues(alpha: 0.5),
                                  letterSpacing: 1.5,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text(
                                'Tu Biblioteca',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          IconButton(
                            icon: const Icon(Icons.more_vert_rounded),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),

                    // Portada del álbum con Glow
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30),
                      child: Hero(
                        tag: 'player_cover_${song.id}',
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.primaryColor.withValues(alpha: 0.2),
                                blurRadius: 40,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(24),
                              child: _buildCover(song.imageUrl),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const Spacer(),

                    // Info de la canción
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  song.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 26),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  song.artist,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                        color: Colors.white.withValues(alpha: 0.6),
                                        fontSize: 18,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              isFav ? Icons.favorite_rounded : Icons.favorite_outline_rounded,
                              color: isFav ? AppTheme.primaryColor : Colors.white,
                              size: 32,
                            ),
                            onPressed: () => library.toggleFavorite(song),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Barra de progreso y tiempos
                    _ProgressBar(player: player),

                    const SizedBox(height: 20),

                    // Controles de reproducción
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            icon: Icon(
                              Icons.shuffle_rounded,
                              size: 28,
                              color: player.shuffleEnabled ? AppTheme.primaryColor : Colors.white.withValues(alpha: 0.6),
                            ),
                            onPressed: player.toggleShuffle,
                          ),
                          IconButton(
                            icon: const Icon(Icons.skip_previous_rounded, size: 48),
                            onPressed: player.playPrevious,
                          ),
                          StreamBuilder<bool>(
                            stream: player.player.playingStream,
                            builder: (context, snap) {
                              final isPlaying = snap.data ?? false;
                              return GestureDetector(
                                onTap: player.togglePlayPause,
                                child: Container(
                                  width: 80,
                                  height: 80,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                                    color: Colors.black,
                                    size: 50,
                                  ),
                                ),
                              );
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.skip_next_rounded, size: 48),
                            onPressed: player.playNext,
                          ),
                          IconButton(
                            icon: Icon(
                              _getRepeatIcon(player.repeatMode),
                              size: 28,
                              color: player.repeatMode != RepeatMode.off ? AppTheme.primaryColor : Colors.white.withValues(alpha: 0.6),
                            ),
                            onPressed: player.toggleRepeat,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 40),

                    // Acciones inferiores
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Icon(Icons.devices_rounded, color: AppTheme.primaryColor),
                          const Spacer(),
                          const Icon(Icons.playlist_play_rounded, size: 28),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  IconData _getRepeatIcon(RepeatMode mode) {
    switch (mode) {
      case RepeatMode.one:
        return Icons.repeat_one_rounded;
      case RepeatMode.all:
      case RepeatMode.off:
        return Icons.repeat_rounded;
    }
  }

  Widget _buildCover(String url) {
    if (url.isEmpty) {
      return Container(
        color: AppTheme.cardColor,
        child: const Icon(Icons.music_note_rounded, color: AppTheme.primaryColor, size: 100),
      );
    }
    return CachedNetworkImage(
      imageUrl: url,
      fit: BoxFit.cover,
      placeholder: (ctx, url) => Container(color: AppTheme.cardColor),
      errorWidget: (ctx, url, err) => Container(
        color: AppTheme.cardColor,
        child: const Icon(Icons.music_note_rounded, color: AppTheme.primaryColor, size: 100),
      ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  final PlayerController player;
  const _ProgressBar({required this.player});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        StreamBuilder<Duration>(
          stream: player.player.positionStream,
          builder: (context, snap) {
            final position = snap.data ?? Duration.zero;
            final duration = player.player.duration ?? Duration.zero;

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 4,
                      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                      overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
                      activeTrackColor: Colors.white,
                      inactiveTrackColor: Colors.white.withValues(alpha: 0.2),
                      thumbColor: Colors.white,
                    ),
                    child: Slider(
                      value: position.inMilliseconds.toDouble(),
                      max: duration.inMilliseconds.toDouble().clamp(0.01, double.infinity),
                      onChanged: (val) {
                        player.player.seek(Duration(milliseconds: val.toInt()));
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _formatDuration(position),
                          style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 12),
                        ),
                        Text(
                          _formatDuration(duration),
                          style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "$twoDigitMinutes:$twoDigitSeconds";
  }
}
