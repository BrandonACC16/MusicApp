import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/song.dart';
import '../services/audio_service.dart';

enum RepeatMode { off, one, all }

class PlayerController extends ChangeNotifier {
  final AudioService _service = AudioService();

  List<Song> _queue = [];
  int _currentIndex = -1;
  bool _isLoading = false;
  String? _errorMessage;
  RepeatMode _repeatMode = RepeatMode.off;
  bool _shuffleEnabled = false;

  AudioPlayer get player => _service.player;
  List<Song> get queue => _queue;
  int get currentIndex => _currentIndex;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  RepeatMode get repeatMode => _repeatMode;
  bool get shuffleEnabled => _shuffleEnabled;
  bool get hasSongActive => _currentIndex >= 0 && _queue.isNotEmpty;

  Song? get currentSong {
    if (_currentIndex >= 0 && _currentIndex < _queue.length) {
      return _queue[_currentIndex];
    }
    return null;
  }

  bool get hasNext =>
      _currentIndex < _queue.length - 1 || _repeatMode == RepeatMode.all;
  bool get hasPrevious => _currentIndex > 0;

  PlayerController() {
    _initService();
  }

  Future<void> _initService() async {
    await _service.init();

    _service.player.currentIndexStream.listen((index) {
      if (index != null && index != _currentIndex) {
        _currentIndex = index;
        _saveLastSong();
        notifyListeners();
      }
    });

    _service.player.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed) {
        _handleSongCompleted();
      }
      notifyListeners();
    });

    await _restoreLastSession();
  }

  Future<void> playSong(List<Song> songs, int index) async {
    _queue = List.from(songs);
    _currentIndex = index;
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _service.loadAndPlay(songs: songs, initialIndex: index);
      _isLoading = false;
      notifyListeners();
      await _saveLastSong();
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'No se pudo cargar la canción.';
      debugPrint('[PlayerController] Error: $e');
      notifyListeners();
    }
  }

  Future<void> playFromQueue(int index) async {
    if (index < 0 || index >= _queue.length) return;
    await playSong(_queue, index);
  }

  /// Inserta una canción inmediatamente después de la actual en la cola.
  Future<void> insertSongNext(Song song) async {
    if (_queue.isEmpty) {
      await playSong([song], 0);
      return;
    }
    final insertAt = _currentIndex + 1;
    _queue.insert(insertAt, song);
    notifyListeners();
    try {
      final pos = _service.player.position;
      await _service.loadAndPlay(songs: _queue, initialIndex: _currentIndex);
      await _service.seek(pos);
    } catch (e) {
      debugPrint('[PlayerController] Error inserting song: $e');
    }
  }

  Future<void> playNext() async {
    if (!hasNext) return;
    if (_repeatMode == RepeatMode.all &&
        _currentIndex == _queue.length - 1) {
      await playFromQueue(0);
    } else {
      await _service.seekToNext();
    }
  }

  Future<void> playPrevious() async {
    final position = _service.player.position;
    if (position.inSeconds > 3) {
      await _service.seek(Duration.zero);
      return;
    }
    if (hasPrevious) {
      await _service.seekToPrevious();
    }
  }

  void togglePlayPause() {
    if (_service.player.playing) {
      _service.pause();
    } else {
      _service.play();
    }
  }

  Future<void> seek(Duration position) async => _service.seek(position);

  void toggleRepeat() {
    switch (_repeatMode) {
      case RepeatMode.off:
        _repeatMode = RepeatMode.all;
        _service.setLoopMode(LoopMode.all);
        break;
      case RepeatMode.all:
        _repeatMode = RepeatMode.one;
        _service.setLoopMode(LoopMode.one);
        break;
      case RepeatMode.one:
        _repeatMode = RepeatMode.off;
        _service.setLoopMode(LoopMode.off);
        break;
    }
    notifyListeners();
  }

  void toggleShuffle() {
    _shuffleEnabled = !_shuffleEnabled;
    _service.setShuffleMode(_shuffleEnabled);
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void _handleSongCompleted() {
    switch (_repeatMode) {
      case RepeatMode.one:
        _service.seek(Duration.zero);
        _service.play();
        break;
      case RepeatMode.all:
        if (_currentIndex == _queue.length - 1) {
          playFromQueue(0);
        }
        break;
      case RepeatMode.off:
        break;
    }
  }

  Future<void> _saveLastSong() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final song = currentSong;
      if (song != null) {
        await prefs.setString('last_song_id', song.id);
        await prefs.setInt('last_queue_index', _currentIndex);
      }
    } catch (e) {
      debugPrint('[PlayerController] Error saving session: $e');
    }
  }

  Future<void> _restoreLastSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final lastSongId = prefs.getString('last_song_id');
      if (lastSongId != null) {
        final index = sampleSongs.indexWhere((s) => s.id == lastSongId);
        if (index != -1) {
          _queue = List.from(sampleSongs);
          _currentIndex = index;
          notifyListeners();
        }
      }
    } catch (e) {
      debugPrint('[PlayerController] Error restoring session: $e');
    }
  }

  @override
  void dispose() {
    _service.dispose();
    super.dispose();
  }
}
