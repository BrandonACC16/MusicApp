import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';
import 'package:audio_session/audio_session.dart';

import '../models/song.dart';

/// AudioService — motor de reproducción puro con just_audio.
class AudioService {
  AudioService._internal();
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;

  final AudioPlayer _player = AudioPlayer();

  AudioPlayer get player => _player;

  Future<void> init() async {
    try {
      final session = await AudioSession.instance;
      await session.configure(const AudioSessionConfiguration.music());
      session.interruptionEventStream.listen((event) {
        if (event.begin) {
          _player.pause();
        } else if (event.type == AudioInterruptionType.pause ||
            event.type == AudioInterruptionType.duck) {
          _player.play();
        }
      });
    } catch (e) {
      debugPrint('[AudioService] init: $e');
    }
  }

  Future<void> loadAndPlay({
    required List<Song> songs,
    required int initialIndex,
  }) async {
    final sources = songs.map((s) {
      return AudioSource.uri(
        Uri.parse(s.audioUrl),
      );
    }).toList();

    await _player.setAudioSource(
      ConcatenatingAudioSource(children: sources),
      initialIndex: initialIndex,
      initialPosition: Duration.zero,
    );
    await _player.play();
  }

  Future<void> play() => _player.play();
  Future<void> pause() => _player.pause();
  Future<void> seekToNext() => _player.seekToNext();
  Future<void> seekToPrevious() => _player.seekToPrevious();
  Future<void> seek(Duration pos) => _player.seek(pos);
  Future<void> setShuffleMode(bool on) => _player.setShuffleModeEnabled(on);
  Future<void> setLoopMode(LoopMode m) => _player.setLoopMode(m);
  void dispose() => _player.dispose();
}
