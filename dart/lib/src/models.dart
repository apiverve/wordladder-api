/// Response models for the Word Ladder Generator API.

/// API Response wrapper.
class WordladderResponse {
  final String status;
  final dynamic error;
  final WordladderData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  WordladderResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory WordladderResponse.fromJson(Map<String, dynamic> json) => WordladderResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? WordladderData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Word Ladder Generator API.

class WordladderData {
  List<WordladderDataPuzzlesItem>? puzzles;
  num? count;
  String? difficulty;
  String? html;
  WordladderDataImage? image;

  WordladderData({
    this.puzzles,
    this.count,
    this.difficulty,
    this.html,
    this.image,
  });

  factory WordladderData.fromJson(Map<String, dynamic> json) => WordladderData(
      puzzles: (json['puzzles'] as List?)?.map((e) => WordladderDataPuzzlesItem.fromJson(e)).toList(),
      count: json['count'],
      difficulty: json['difficulty'],
      html: json['html'],
      image: json['image'] != null ? WordladderDataImage.fromJson(json['image']) : null,
    );
}

class WordladderDataPuzzlesItem {
  String? startWord;
  String? endWord;
  num? steps;
  List<String>? solution;
  bool? solvable;
  String? difficulty;

  WordladderDataPuzzlesItem({
    this.startWord,
    this.endWord,
    this.steps,
    this.solution,
    this.solvable,
    this.difficulty,
  });

  factory WordladderDataPuzzlesItem.fromJson(Map<String, dynamic> json) => WordladderDataPuzzlesItem(
      startWord: json['startWord'],
      endWord: json['endWord'],
      steps: json['steps'],
      solution: (json['solution'] as List?)?.cast<String>(),
      solvable: json['solvable'],
      difficulty: json['difficulty'],
    );
}

class WordladderDataImage {
  String? imageName;
  String? format;
  String? downloadURL;
  num? expires;

  WordladderDataImage({
    this.imageName,
    this.format,
    this.downloadURL,
    this.expires,
  });

  factory WordladderDataImage.fromJson(Map<String, dynamic> json) => WordladderDataImage(
      imageName: json['imageName'],
      format: json['format'],
      downloadURL: json['downloadURL'],
      expires: json['expires'],
    );
}

class WordladderRequest {
  String? start;
  String? end;
  String? difficulty;
  int? count;
  bool? image;

  WordladderRequest({
    this.start,
    this.end,
    this.difficulty,
    this.count,
    this.image,
  });

  Map<String, dynamic> toJson() => {
      if (start != null) 'start': start,
      if (end != null) 'end': end,
      if (difficulty != null) 'difficulty': difficulty,
      if (count != null) 'count': count,
      if (image != null) 'image': image,
    };
}
