class Playlist {
  final String id;
  final String name;
  final List<String> songIds; // IDs de canciones, no objetos Song

  Playlist({
    required this.id,
    required this.name,
    List<String>? songIds,
  }) : songIds = songIds ?? [];

  /// Serialización a JSON para shared_preferences
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'songIds': songIds,
  };

  /// Deserialización desde JSON
  factory Playlist.fromJson(Map<String, dynamic> json) => Playlist(
    id: json['id'] as String,
    name: json['name'] as String,
    songIds: List<String>.from(json['songIds'] ?? []),
  );

  /// Crea una copia con campos modificados
  Playlist copyWith({String? name, List<String>? songIds}) => Playlist(
    id: id,
    name: name ?? this.name,
    songIds: songIds ?? List.from(this.songIds),
  );
}
