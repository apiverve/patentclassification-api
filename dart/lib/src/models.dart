/// Response models for the Patent Classification Lookup API.

/// API Response wrapper.
class PatentclassificationResponse {
  final String status;
  final dynamic error;
  final PatentclassificationData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  PatentclassificationResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory PatentclassificationResponse.fromJson(Map<String, dynamic> json) => PatentclassificationResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? PatentclassificationData.fromJson(json['data']) : null,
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

/// Response data for the Patent Classification Lookup API.

class PatentclassificationData {
  String? code;
  String? level;
  String? title;
  num? patents;
  PatentclassificationDataSection? section;
  PatentclassificationDataClass? classValue;
  PatentclassificationDataSubclass? subclass;
  PatentclassificationDataMaingroup? mainGroup;
  List<dynamic>? children;

  PatentclassificationData({
    this.code,
    this.level,
    this.title,
    this.patents,
    this.section,
    this.classValue,
    this.subclass,
    this.mainGroup,
    this.children,
  });

  factory PatentclassificationData.fromJson(Map<String, dynamic> json) => PatentclassificationData(
      code: json['code'],
      level: json['level'],
      title: json['title'],
      patents: json['patents'],
      section: json['section'] != null ? PatentclassificationDataSection.fromJson(json['section']) : null,
      classValue: json['class'] != null ? PatentclassificationDataClass.fromJson(json['class']) : null,
      subclass: json['subclass'] != null ? PatentclassificationDataSubclass.fromJson(json['subclass']) : null,
      mainGroup: json['mainGroup'] != null ? PatentclassificationDataMaingroup.fromJson(json['mainGroup']) : null,
      children: (json['children'] as List?)?.cast<dynamic>(),
    );
}

class PatentclassificationDataSection {
  String? code;
  String? title;

  PatentclassificationDataSection({
    this.code,
    this.title,
  });

  factory PatentclassificationDataSection.fromJson(Map<String, dynamic> json) => PatentclassificationDataSection(
      code: json['code'],
      title: json['title'],
    );
}

class PatentclassificationDataClass {
  String? code;
  String? title;

  PatentclassificationDataClass({
    this.code,
    this.title,
  });

  factory PatentclassificationDataClass.fromJson(Map<String, dynamic> json) => PatentclassificationDataClass(
      code: json['code'],
      title: json['title'],
    );
}

class PatentclassificationDataSubclass {
  String? code;
  String? title;
  num? patents;

  PatentclassificationDataSubclass({
    this.code,
    this.title,
    this.patents,
  });

  factory PatentclassificationDataSubclass.fromJson(Map<String, dynamic> json) => PatentclassificationDataSubclass(
      code: json['code'],
      title: json['title'],
      patents: json['patents'],
    );
}

class PatentclassificationDataMaingroup {
  String? code;
  String? title;
  num? patents;

  PatentclassificationDataMaingroup({
    this.code,
    this.title,
    this.patents,
  });

  factory PatentclassificationDataMaingroup.fromJson(Map<String, dynamic> json) => PatentclassificationDataMaingroup(
      code: json['code'],
      title: json['title'],
      patents: json['patents'],
    );
}

class PatentclassificationRequest {
  String? code;
  String? search;

  PatentclassificationRequest({
    this.code,
    this.search,
  });

  Map<String, dynamic> toJson() => {
      if (code != null) 'code': code,
      if (search != null) 'search': search,
    };
}
