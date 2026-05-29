class Song {
  final String id;
  final String title;
  final String artist;
  final String album;
  final String audioUrl;
  final String imageUrl;
  final String duration;
  bool isFavorite;

  /// true si la canción viene del almacenamiento local del dispositivo
  final bool isLocal;

  /// ID numérico del MediaStore de Android (para consultar artwork local)
  final int? localId;

  Song({
    required this.id,
    required this.title,
    required this.artist,
    this.album = "Aura Album",
    required this.audioUrl,
    required this.imageUrl,
    required this.duration,
    this.isFavorite = false,
    this.isLocal = false,
    this.localId,
  });

  void toggleFavorite() => isFavorite = !isFavorite;
}

// ── Canciones predeterminadas (siempre disponibles) ───────────────────────────
final List<Song> sampleSongs = [
  Song(
    id: '1',
    title: 'Crazyz',
    artist: 'Fuerza Regida',
    album: 'Pa Que Hablen',
    audioUrl:
        'https://www.image2url.com/r2/default/audio/1776313277227-761a0b5d-775a-4ce6-a6d2-984bdf690fa1.mp3',
    imageUrl:
        'https://i.scdn.co/image/ab67616d0000b273ad57982065339f7dc2058efe',
    duration: '3:05',
  ),
  Song(
    id: '2',
    title: 'Chiclona',
    artist: 'PesoPluma, Tito double P',
    album: 'GÉNESIS',
    audioUrl:
        'https://www.image2url.com/r2/default/audio/1776313354303-c492efde-9197-4a7b-b074-f7d152ac85cd.mp3',
    imageUrl: 'https://i.ytimg.com/vi/g-xReg5oQRQ/maxresdefault.jpg',
    duration: '2:52',
  ),
  Song(
    id: '3',
    title: 'Alaska',
    artist: 'Victor Mendivil',
    album: 'Single',
    audioUrl:
        'https://www.image2url.com/r2/default/audio/1776313405613-d4ba0f5e-8c01-4845-8a42-827bdf522aba.mp3',
    imageUrl:
        'https://i.scdn.co/image/ab67616d0000b27343f359632e2a66dd692c519f',
    duration: '3:26',
  ),
  Song(
    id: '4',
    title: 'Nelly E.I.',
    artist: 'Nelly',
    audioUrl:
        'https://www.image2url.com/r2/default/audio/1776391339002-68875244-576a-47d8-b038-d746ebdf9320.mp3',
    imageUrl:
        'https://cdn-images.dzcdn.net/images/cover/2a87cd2c8784eb92c6e28aa90f5783d8/1900x1900-000000-80-0-0.jpg',
    duration: '4:18',
  ),
  Song(
    id: '5',
    title: 'Dopamina',
    artist: 'Peso Pluma y Tito double P',
    audioUrl:
        'https://www.image2url.com/r2/default/audio/1776313488658-51d5fab4-e175-4a3d-81ee-d9a60115e585.mp3',
    imageUrl:
        'https://kebuenahidalgo.com.mx/wp-content/uploads/2025/12/Dopamina-Peso-Pluma-Tito.jpg',
    duration: '3:05',
  ),
  Song(
    id: '6',
    title: 'Sabanas Blancas',
    artist: 'La Santa Grifa',
    audioUrl:
        'https://www.image2url.com/r2/default/audio/1776391574414-36c23c04-1db2-4e1a-87e4-0eaeead8c6b2.m4a',
    imageUrl:
        'https://ih1.redbubble.net/image.5715047095.7826/fposter,small,wall_texture,square_product,600x600.jpg',
    duration: '4:19',
  ),
  Song(
    id: '7',
    title: 'Dedos de gorila',
    artist: 'La Santa Grifa',
    audioUrl:
        'https://www.image2url.com/r2/default/audio/1776391724580-456557d5-550a-4f9c-88e6-eaba667d35b3.m4a',
    imageUrl:
        'https://is1-ssl.mzstatic.com/image/thumb/Music126/v4/39/af/ab/39afab10-7761-102b-e5f7-ee8ae7f83d53/5063181439279_cover.jpg/1200x630wp-60.jpg',
    duration: '3:26',
  ),
  Song(
    id: '8',
    title: 'Trans Am 98',
    artist: 'Beto Quintanilla',
    audioUrl:
        'https://www.image2url.com/r2/default/audio/1776392193754-faa5c32c-1abf-4f7b-83f3-45120422020e.mp3',
    imageUrl:
        'https://i.scdn.co/image/ab67616d0000b273a7044f08b504776f46b6dbb3',
    duration: '2:45',
  ),
  Song(
    id: '9',
    title: 'Mi ultimo contrabando',
    artist: 'Beto Quintanilla',
    audioUrl:
        'https://www.image2url.com/r2/default/audio/1776392438963-5be7d1f7-073a-4fbb-9957-4d2fd43418b7.mp3',
    imageUrl:
        'https://i.scdn.co/image/ab67616d00001e023af8632642a6778b54092799',
    duration: '2:46',
  ),
  Song(
    id: '10',
    title: 'CHOLO 2',
    artist: 'Victor Mendivil',
    audioUrl:
        'https://www.image2url.com/r2/default/audio/1776393380667-60089152-71f4-4629-aba5-6c96ffd26bf4.mp3',
    imageUrl:
        'https://i.ytimg.com/vi/jNmAZNvL3UU/maxresdefault.jpg',
    duration: '3:13',
  ),
];
