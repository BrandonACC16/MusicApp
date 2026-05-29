import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/song.dart';
import '../providers/library_controller.dart';
import '../providers/player_controller.dart';
import '../theme/app_theme.dart';

class SongTile extends StatefulWidget {
  final Song song;
  final VoidCallback onTap;
  final VoidCallback? onRemove;
  final bool showFavoriteButton;

  const SongTile({
    super.key,
    required this.song,
    required this.onTap,
    this.onRemove,
    this.showFavoriteButton = false,
  });

  @override
  State<SongTile> createState() => _SongTileState();
}

class _SongTileState extends State<SongTile> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    _controller.forward().then((_) {
      _controller.reverse();
      widget.onTap();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Consumer<PlayerController>(
        builder: (context, player, _) {
          final isPlaying = player.currentSong?.id == widget.song.id;
          
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: isPlaying ? AppTheme.primaryColor.withValues(alpha: 0.1) : Colors.transparent,
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              onTap: _handleTap,
              leading: Stack(
                alignment: Alignment.center,
                children: [
                  Hero(
                    tag: 'song_cover_${widget.song.id}',
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: _buildCover(),
                    ),
                  ),
                  if (isPlaying)
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: _EqualizerIcon(),
                    ),
                ],
              ),
              title: Text(
                widget.song.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: isPlaying ? AppTheme.primaryColor : Colors.white,
                      fontWeight: isPlaying ? FontWeight.bold : FontWeight.w600,
                    ),
              ),
              subtitle: Text(
                widget.song.artist,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (widget.showFavoriteButton)
                    Consumer<LibraryController>(
                      builder: (context, library, _) {
                        final isFav = library.isFavorite(widget.song.id);
                        return IconButton(
                          icon: Icon(
                            isFav ? Icons.favorite_rounded : Icons.favorite_outline_rounded,
                            color: isFav ? AppTheme.primaryColor : Colors.grey,
                            size: 24,
                          ),
                          onPressed: () => library.toggleFavorite(widget.song),
                        );
                      },
                    ),
                  IconButton(
                    icon: const Icon(Icons.more_vert_rounded, color: Colors.grey, size: 22),
                    onPressed: () => _handleMenuAction(context),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCover() {
    if (widget.song.isLocal && widget.song.imageUrl.isNotEmpty) {
      return Image.network(
        widget.song.imageUrl,
        width: 52,
        height: 52,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _localFallback(),
      );
    }
    
    if (widget.song.imageUrl.isEmpty) return _localFallback();
    
    return CachedNetworkImage(
      imageUrl: widget.song.imageUrl,
      width: 52,
      height: 52,
      fit: BoxFit.cover,
      placeholder: (ctx, url) => Container(color: AppTheme.cardColor),
      errorWidget: (ctx, url, err) => _localFallback(),
    );
  }

  Widget _localFallback() => Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.music_note_rounded, color: AppTheme.primaryColor, size: 28),
      );

  void _handleMenuAction(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => BottomSheet(
        onClosing: () {},
        builder: (context) => Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.playlist_add_rounded, color: AppTheme.primaryColor),
                title: const Text('Agregar a Playlist'),
                onTap: () {
                  Navigator.pop(context);
                  _showAddToPlaylistDialog(context);
                },
              ),
              if (widget.onRemove != null)
                ListTile(
                  leading: const Icon(Icons.playlist_remove_rounded, color: Colors.redAccent),
                  title: const Text('Eliminar de la playlist', style: TextStyle(color: Colors.redAccent)),
                  onTap: () {
                    Navigator.pop(context);
                    widget.onRemove!();
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddToPlaylistDialog(BuildContext context) {
    final library = Provider.of<LibraryController>(context, listen: false);
    final playlists = library.playlists;

    showModalBottomSheet(
      context: context,
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Agregar a Playlist', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 20),
            if (playlists.isEmpty)
              const Padding(
                padding: EdgeInsets.all(20),
                child: Text('No tienes playlists creadas.', style: TextStyle(color: Colors.grey)),
              )
            else
              ...playlists.map(
                (pl) => ListTile(
                  leading: const Icon(Icons.queue_music_rounded, color: AppTheme.primaryColor),
                  title: Text(pl.name),
                  subtitle: Text('${pl.songIds.length} canciones'),
                  onTap: () {
                    library.addSongToPlaylist(pl.id, widget.song.id);
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text('Agregada a "${pl.name}"'),
                    ));
                  },
                ),
              ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _EqualizerIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        3,
        (index) => _Bar(delay: index * 100),
      ),
    );
  }
}

class _Bar extends StatefulWidget {
  final int delay;
  const _Bar({required this.delay});

  @override
  State<_Bar> createState() => _BarState();
}

class _BarState extends State<_Bar> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 4, end: 18).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) => Container(
        margin: const EdgeInsets.symmetric(horizontal: 1.5),
        width: 3,
        height: _animation.value,
        decoration: BoxDecoration(
          color: AppTheme.primaryColor,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}
