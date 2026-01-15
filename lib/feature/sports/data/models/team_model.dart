class TeamModel {
  final String name;
  final String badge;

  TeamModel({
    required this.name,
    required this.badge,
  });

  factory TeamModel.fromJson(Map<String, dynamic> json) {
    return TeamModel(
      name: json['name'] as String? ?? '',
      badge: json['badge'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'badge': badge,
    };
  }
}

