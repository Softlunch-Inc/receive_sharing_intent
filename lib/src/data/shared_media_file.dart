part of receive_sharing_intent;

class SharedMediaFile {
  /// Shared file path, url or the text
  /// NOTE. All files are copied to a temp cache folder
  final String path;

  /// Video thumbnail
  final String? thumbnail;

  /// Video duration in milliseconds
  final int? duration;

  /// Shared media type
  final SharedMediaType type;

  /// Mime type of the file.
  /// i.e. image/jpeg, video/mp4, text/plain
  final String? mimeType;

  /// Post message iOS ONLY
  final String? message;

  /// 원본 파일의 생성(추가) 시각 epoch millis
  final int? originalCreatedAtMs;

  /// 원본 파일의 수정 시각 epoch millis
  final int? originalModifiedAtMs;

  SharedMediaFile({
    required this.path,
    required this.type,
    this.thumbnail,
    this.duration,
    this.mimeType,
    this.message,
    this.originalCreatedAtMs,
    this.originalModifiedAtMs,
  });

  SharedMediaFile.fromMap(Map<String, dynamic> json)
      : path = json['path'],
        thumbnail = json['thumbnail'],
        duration = json['duration'],
        type = SharedMediaType.fromValue(json['type']),
        mimeType = json['mimeType'],
        message = json['message'],
        originalCreatedAtMs = (json['originalCreatedAtMs'] as num?)?.toInt(),
        originalModifiedAtMs = (json['originalModifiedAtMs'] as num?)?.toInt();

  DateTime? get originalCreatedAt => originalCreatedAtMs != null
      ? DateTime.fromMillisecondsSinceEpoch(originalCreatedAtMs!)
      : null;

  DateTime? get originalModifiedAt => originalModifiedAtMs != null
      ? DateTime.fromMillisecondsSinceEpoch(originalModifiedAtMs!)
      : null;

  Map<String, dynamic> toMap() {
    return {
      'path': path,
      'thumbnail': thumbnail,
      'duration': duration,
      'type': type.value,
      'mimeType': mimeType,
      'message': message,
      'originalCreatedAtMs': originalCreatedAtMs,
      'originalModifiedAtMs': originalModifiedAtMs,
    };
  }
}

enum SharedMediaType {
  image('image'),
  video('video'),
  text('text'),
  file('file'),
  url('url');

  final String value;

  const SharedMediaType(this.value);

  static SharedMediaType fromValue(String value) {
    return SharedMediaType.values.firstWhere((e) => e.value == value);
  }
}
