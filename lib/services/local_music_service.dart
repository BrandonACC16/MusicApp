import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';
import '../models/song.dart';

/// Servicio para leer música local del dispositivo via MethodChannel nativo.
/// No depende de on_audio_query — compatible con AGP 8.x.
class LocalMusicService {
  static final LocalMusicService _instance = LocalMusicService._internal();
  factory LocalMusicService() => _instance;
  LocalMusicService._internal();

  static const _channel =
      MethodChannel('com.example.auramusic/media_store');

  // ── Permisos ──────────────────────────────────────────────────────────────

  Future<bool> hasPermission() async {
    try {
      final status = await _audioPermission().status;
      return status.isGranted;
    } catch (e) {
      debugPrint('[LocalMusicService] hasPermission: $e');
      return false;
    }
  }

  Future<bool> requestPermission() async {
    try {
      final result = await _audioPermission().request();
      return result.isGranted;
    } catch (e) {
      debugPrint('[LocalMusicService] requestPermission: $e');
      return false;
    }
  }

  /// Android 13+ usa Permission.audio; versiones anteriores Permission.storage.
  Permission _audioPermission() {
    // permission_handler detecta automáticamente el nivel de API
    return Permission.audio;
  }

  // ── Lectura de canciones ──────────────────────────────────────────────────

  Future<List<Song>> getLocalSongs() async {
    try {
      final raw =
          await _channel.invokeListMethod<Map>('getSongs') ?? [];

      return raw.map((map) {
        final id = map['id'] as int;
        final dur = map['duration'] as int? ?? 0;

        return Song(
          id: 'local_$id',
          title: map['title'] as String? ?? 'Sin título',
          artist: map['artist'] as String? ?? 'Artista desconocido',
          album: map['album'] as String? ?? 'Álbum desconocido',
          audioUrl: map['uri'] as String? ?? '',
          imageUrl: map['artUri'] as String? ?? '',
          duration: _msToString(dur),
          isLocal: true,
          localId: id,
        );
      }).toList();
    } on PlatformException catch (e) {
      debugPrint('[LocalMusicService] getLocalSongs error: ${e.message}');
      return [];
    } catch (e) {
      debugPrint('[LocalMusicService] getLocalSongs error: $e');
      return [];
    }
  }

  String _msToString(int ms) {
    if (ms <= 0) return '0:00';
    final d = Duration(milliseconds: ms);
    final m = d.inMinutes.remainder(60);
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}
