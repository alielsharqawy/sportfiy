class SourceModel {
  final String id;
  final int streamNo;
  final String language;
  final bool hd;
  final String embedUrl;
  final String source;
  final int viewers;

  SourceModel({
    required this.id,
    required this.streamNo,
    required this.language,
    required this.hd,
    required this.embedUrl,
    required this.source,
    required this.viewers,
  });

  factory SourceModel.fromJson(Map<String, dynamic> json) {
    return SourceModel(
      id: json['id'] as String? ?? '',
      streamNo: json['streamNo'] as int? ?? 0,
      language: json['language'] as String? ?? '',
      hd: json['hd'] as bool? ?? false,
      embedUrl: json['embedUrl'] as String? ?? '',
      source: json['source'] as String? ?? '',
      viewers: json['viewers'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'streamNo': streamNo,
      'language': language,
      'hd': hd,
      'embedUrl': embedUrl,
      'source': source,
      'viewers': viewers,
    };
  }
}

