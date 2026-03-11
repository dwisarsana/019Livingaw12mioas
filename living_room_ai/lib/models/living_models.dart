class LivingProject {
  final String id;
  final String name;
  final String livingStyle;
  final int comfortScore;
  final int socialLayoutRating;
  final DateTime lastModified;
  final String imagePath; // Mock path for now

  LivingProject({
    required this.id,
    required this.name,
    required this.livingStyle,
    required this.comfortScore,
    required this.socialLayoutRating,
    required this.lastModified,
    required this.imagePath,
  });

  factory LivingProject.fromJson(Map<String, dynamic> json) {
    return LivingProject(
      id: json['id'],
      name: json['name'],
      livingStyle: json['livingStyle'],
      comfortScore: json['comfortScore'],
      socialLayoutRating: json['socialLayoutRating'],
      lastModified: DateTime.parse(json['lastModified']),
      imagePath: json['imagePath'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'livingStyle': livingStyle,
      'comfortScore': comfortScore,
      'socialLayoutRating': socialLayoutRating,
      'lastModified': lastModified.toIso8601String(),
      'imagePath': imagePath,
    };
  }
}

class LivingSettings {
  final String appearanceMode; // Warm Home, Neutral Living, Evening Lounge
  final String animationLevel; // Subtle, Balanced, Dynamic
  final bool hapticFeedbackEnabled;

  LivingSettings({
    this.appearanceMode = 'Warm Home',
    this.animationLevel = 'Balanced',
    this.hapticFeedbackEnabled = true,
  });

  factory LivingSettings.fromJson(Map<String, dynamic> json) {
    return LivingSettings(
      appearanceMode: json['appearanceMode'] ?? 'Warm Home',
      animationLevel: json['animationLevel'] ?? 'Balanced',
      hapticFeedbackEnabled: json['hapticFeedbackEnabled'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'appearanceMode': appearanceMode,
      'animationLevel': animationLevel,
      'hapticFeedbackEnabled': hapticFeedbackEnabled,
    };
  }

  LivingSettings copyWith({
    String? appearanceMode,
    String? animationLevel,
    bool? hapticFeedbackEnabled,
  }) {
    return LivingSettings(
      appearanceMode: appearanceMode ?? this.appearanceMode,
      animationLevel: animationLevel ?? this.animationLevel,
      hapticFeedbackEnabled: hapticFeedbackEnabled ?? this.hapticFeedbackEnabled,
    );
  }
}
