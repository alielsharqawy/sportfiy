class TableTeamModel {
  final int id;
  final String name;
  final String shortName;
  final String tla;
  final String crest;

  TableTeamModel({
    required this.id,
    required this.name,
    required this.shortName,
    required this.tla,
    required this.crest,
  });

  factory TableTeamModel.fromJson(Map<String, dynamic> json) {
    return TableTeamModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      shortName: json['shortName'] as String? ?? '',
      tla: json['tla'] as String? ?? '',
      crest: json['crest'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'shortName': shortName,
      'tla': tla,
      'crest': crest,
    };
  }
}

