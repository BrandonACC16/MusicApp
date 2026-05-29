import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/song.dart';
import '../models/playlist.dart';
import '../services/local_music_service.dart';

/// LibraryController: Maneja favoritos y playlists con persistencia local.
class LibraryController extends ChangeNotifier {
  List<String> _favoriteSongIds = [];
  List<Playlist> _playlists = [];
  List<Song> _localSongs = [];
  bool _isScanning = false;

  // ── Getters ───────────────────────────────────────────────────────────────
  List<String> get favoriteSongIds => List.unmodifiable(_favoriteSongIds);
  List<Playlist> get playlists => List.unmodifiable(_playlists);
  List<Song> get localSongs => List.unmodifiable(_localSongs);
  bool get isScanning => _isScanning;

  /// Todas las canciones disponibles (preinstaladas + locales)
  List<Song> get allSongs => [...sampleSongs, ..._localSongs];

  List<Song> get favoriteSongs =>
      allSongs.where((s) => _favoriteSongIds.contains(s.id)).toList();

  /// Agrupa artistas únicos desde la lista de todas las canciones
  Map<String, List<Song>> get artistsMap {
    final map = <String, List<Song>>{};
    for (final song in allSongs) {
      map.putIfAbsent(song.artist, () => []).add(song);
    }
    return map;
  }

  // ── Inicialización ────────────────────────────────────────────────────────
  LibraryController() {
    _loadAll();
  }

  Future<void> _loadAll() async {
    await Future.wait([_loadFavorites(), _loadPlaylists()]);
    // Sincroniza el campo isFavorite en memoria
    for (final song in sampleSongs) {
      song.isFavorite = _favoriteSongIds.contains(song.id);
    }
    // Iniciamos escaneo en segundo plano sin bloquear el arranque de la app
    scanLocalSongs(requestPermissions: false);
    notifyListeners();
  }

  Future<void> scanLocalSongs({bool requestPermissions = true}) async {
    _isScanning = true;
    notifyListeners();
    try {
      final service = LocalMusicService();
      bool hasPerm = await service.hasPermission();
      
      if (!hasPerm && requestPermissions) {
        hasPerm = await service.requestPermission();
      }
      
      if (!hasPerm) {
        debugPrint('[LibraryController] No hay permisos para escanear');
        return;
      }
      
      final songs = await service.getLocalSongs();
      _localSongs = songs;
      
      // Sync favorites for local songs
      for (final song in _localSongs) {
        song.isFavorite = _favoriteSongIds.contains(song.id);
      }
    } catch (e) {
      debugPrint('[LibraryController] scanLocalSongs error: $e');
    } finally {
      _isScanning = false;
      notifyListeners();
    }
  }

  // ── Favoritos ─────────────────────────────────────────────────────────────

  bool isFavorite(String songId) => _favoriteSongIds.contains(songId);

  Future<void> toggleFavorite(Song song) async {
    if (_favoriteSongIds.contains(song.id)) {
      _favoriteSongIds.remove(song.id);
      song.isFavorite = false;
    } else {
      _favoriteSongIds.add(song.id);
      song.isFavorite = true;
    }
    notifyListeners();
    await _saveFavorites();
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    _favoriteSongIds = prefs.getStringList('favorites') ?? [];
  }

  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorites', _favoriteSongIds);
  }

  // ── Playlists ─────────────────────────────────────────────────────────────

  Future<void> createPlaylist(String name) async {
    final playlist = Playlist(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      songIds: [],
    );
    _playlists.add(playlist);
    notifyListeners();
    await _savePlaylists();
  }

  Future<void> deletePlaylist(String playlistId) async {
    _playlists.removeWhere((p) => p.id == playlistId);
    notifyListeners();
    await _savePlaylists();
  }

  Future<void> addSongToPlaylist(String playlistId, String songId) async {
    final index = _playlists.indexWhere((p) => p.id == playlistId);
    if (index == -1) return;
    if (_playlists[index].songIds.contains(songId)) return; // Evita duplicados
    _playlists[index].songIds.add(songId);
    notifyListeners();
    await _savePlaylists();
  }

  Future<void> removeSongFromPlaylist(String playlistId, String songId) async {
    final index = _playlists.indexWhere((p) => p.id == playlistId);
    if (index == -1) return;
    _playlists[index].songIds.remove(songId);
    notifyListeners();
    await _savePlaylists();
  }

  /// Retorna las canciones reales de una playlist dado su ID
  List<Song> getSongsForPlaylist(String playlistId) {
    final playlist = _playlists.firstWhere(
      (p) => p.id == playlistId,
      orElse: () => Playlist(id: '', name: '', songIds: []),
    );
    
    // Mantenemos el orden de playlist.songIds
    final songs = <Song>[];
    for (final id in playlist.songIds) {
      final song = allSongs.firstWhere((s) => s.id == id, orElse: () => Song(id: '', title: '', artist: '', audioUrl: '', imageUrl: '', duration: ''));
      if (song.id.isNotEmpty) {
        songs.add(song);
      }
    }
    return songs;
  }

  Future<void> reorderPlaylist(String playlistId, int oldIndex, int newIndex) async {
    final index = _playlists.indexWhere((p) => p.id == playlistId);
    if (index == -1) return;
    
    if (newIndex > oldIndex) {
      newIndex -= 1;
    }
    
    final id = _playlists[index].songIds.removeAt(oldIndex);
    _playlists[index].songIds.insert(newIndex, id);
    
    notifyListeners();
    await _savePlaylists();
  }

  /// Verifica si una canción ya está en una playlist
  bool isSongInPlaylist(String playlistId, String songId) {
    final playlist = _playlists.firstWhere(
      (p) => p.id == playlistId,
      orElse: () => Playlist(id: '', name: '', songIds: []),
    );
    return playlist.songIds.contains(songId);
  }

  Future<void> _loadPlaylists() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString('playlists');
    if (jsonStr != null) {
      final List<dynamic> decoded = jsonDecode(jsonStr);
      _playlists = decoded.map((e) => Playlist.fromJson(e)).toList();
    }
  }

  Future<void> _savePlaylists() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(_playlists.map((p) => p.toJson()).toList());
    await prefs.setString('playlists', encoded);
  }
}
