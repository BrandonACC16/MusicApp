import 'package:flutter/material.dart';
import 'playlist_detail_screen.dart';
import 'package:provider/provider.dart';
import '../providers/library_controller.dart';
import '../providers/player_controller.dart';
import '../widgets/song_tile.dart';
import '../theme/app_theme.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header con botón de nueva playlist
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Tu Biblioteca', style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 28)),
                  IconButton(
                    icon: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: AppTheme.primaryColor,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.add_rounded, color: Colors.black, size: 24),
                    ),
                    onPressed: () => _showCreatePlaylistDialog(context),
                  ),
                ],
              ),
            ),

            // Custom Tabs
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: AppTheme.cardColor.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(16),
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: AppTheme.primaryColor,
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelColor: Colors.black,
                unselectedLabelColor: Colors.white,
                labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                tabs: const [
                  Tab(text: 'Locales'),
                  Tab(text: 'Favoritos'),
                  Tab(text: 'Playlists'),
                ],
              ),
            ),

            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _LocalTab(),
                  _FavoritesTab(),
                  _PlaylistsTab(),
                ],
              ),
            ),
            // Espacio para el mini player
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  void _showCreatePlaylistDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surfaceColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Nueva Playlist'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Nombre de la playlist',
            focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppTheme.primaryColor)),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () {
              if (controller.text.isNotEmpty) {
                Provider.of<LibraryController>(context, listen: false).createPlaylist(controller.text);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Playlist creada')));
              }
            },
            child: const Text('Crear'),
          ),
        ],
      ),
    );
  }
}

class _LocalTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer2<LibraryController, PlayerController>(
      builder: (context, library, player, _) {
        if (library.isScanning) {
          return const Center(child: CircularProgressIndicator(color: AppTheme.primaryColor));
        }
        if (library.localSongs.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('No hay canciones locales', style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () => library.scanLocalSongs(requestPermissions: true),
                  child: const Text('Refrescar', style: TextStyle(color: AppTheme.primaryColor)),
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.only(top: 10),
          itemCount: library.localSongs.length,
          itemBuilder: (context, index) {
            final song = library.localSongs[index];
            return SongTile(
              song: song,
              showFavoriteButton: true,
              onTap: () => player.playSong(library.localSongs.toList(), index),
            );
          },
        );
      },
    );
  }
}

class _FavoritesTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer2<LibraryController, PlayerController>(
      builder: (context, library, player, _) {
        if (library.favoriteSongs.isEmpty) {
          return const Center(child: Text('Aún no tienes favoritos', style: TextStyle(color: Colors.grey)));
        }
        return ListView.builder(
          padding: const EdgeInsets.only(top: 10),
          itemCount: library.favoriteSongs.length,
          itemBuilder: (context, index) {
            final song = library.favoriteSongs[index];
            return SongTile(
              song: song,
              showFavoriteButton: true,
              onTap: () => player.playSong(library.favoriteSongs, index),
            );
          },
        );
      },
    );
  }
}

class _PlaylistsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<LibraryController>(
      builder: (context, library, _) {
        if (library.playlists.isEmpty) {
          return const Center(child: Text('No has creado playlists', style: TextStyle(color: Colors.grey)));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: library.playlists.length,
          itemBuilder: (context, index) {
            final playlist = library.playlists[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: AppTheme.cardColor.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.music_note_rounded, color: AppTheme.primaryColor, size: 30),
                ),
                title: Text(playlist.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                subtitle: Text('${playlist.songIds.length} canciones', style: const TextStyle(color: Colors.grey)),
                trailing: const Icon(Icons.chevron_right_rounded, color: Colors.grey),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PlaylistDetailScreen(playlist: playlist),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
