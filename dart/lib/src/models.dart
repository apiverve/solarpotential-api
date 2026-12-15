/// Response models for the Solar Potential API.

/// API Response wrapper.
class SolarpotentialResponse {
  final String status;
  final dynamic error;
  final SolarpotentialData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  SolarpotentialResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory SolarpotentialResponse.fromJson(Map<String, dynamic> json) => SolarpotentialResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? SolarpotentialData.fromJson(json['data']) : null,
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

/// Response data for the Solar Potential API.

class SolarpotentialData {
  SolarpotentialDataCoordinates? coordinates;
  SolarpotentialDataUsablehours? usableHours;
  String? bestDirection;
  num? cloudFactor;
  String? cloudFactorSource;
  num? daylightHours;
  num? peakSunHours;
  num? annualIrradianceKWhPerM2;
  List<num>? monthlyPeakSunHours;
  num? estimatedYieldKWhPerKWp;
  num? optimalTiltDegrees;
  String? irradianceSource;
  String? disclaimer;

  SolarpotentialData({
    this.coordinates,
    this.usableHours,
    this.bestDirection,
    this.cloudFactor,
    this.cloudFactorSource,
    this.daylightHours,
    this.peakSunHours,
    this.annualIrradianceKWhPerM2,
    this.monthlyPeakSunHours,
    this.estimatedYieldKWhPerKWp,
    this.optimalTiltDegrees,
    this.irradianceSource,
    this.disclaimer,
  });

  factory SolarpotentialData.fromJson(Map<String, dynamic> json) => SolarpotentialData(
      coordinates: json['coordinates'] != null ? SolarpotentialDataCoordinates.fromJson(json['coordinates']) : null,
      usableHours: json['usableHours'] != null ? SolarpotentialDataUsablehours.fromJson(json['usableHours']) : null,
      bestDirection: json['bestDirection'],
      cloudFactor: json['cloudFactor'],
      cloudFactorSource: json['cloudFactorSource'],
      daylightHours: json['daylightHours'],
      peakSunHours: json['peakSunHours'],
      annualIrradianceKWhPerM2: json['annualIrradianceKWhPerM2'],
      monthlyPeakSunHours: (json['monthlyPeakSunHours'] as List?)?.cast<num>(),
      estimatedYieldKWhPerKWp: json['estimatedYieldKWhPerKWp'],
      optimalTiltDegrees: json['optimalTiltDegrees'],
      irradianceSource: json['irradianceSource'],
      disclaimer: json['disclaimer'],
    );
}

class SolarpotentialDataCoordinates {
  num? latitude;
  num? longitude;

  SolarpotentialDataCoordinates({
    this.latitude,
    this.longitude,
  });

  factory SolarpotentialDataCoordinates.fromJson(Map<String, dynamic> json) => SolarpotentialDataCoordinates(
      latitude: json['latitude'],
      longitude: json['longitude'],
    );
}

class SolarpotentialDataUsablehours {
  num? avgDailyUsableSunlightHours;
  num? yearlyUsableSunlightHoursRaw;
  num? adjustedYearlyUsableSunlightHours;

  SolarpotentialDataUsablehours({
    this.avgDailyUsableSunlightHours,
    this.yearlyUsableSunlightHoursRaw,
    this.adjustedYearlyUsableSunlightHours,
  });

  factory SolarpotentialDataUsablehours.fromJson(Map<String, dynamic> json) => SolarpotentialDataUsablehours(
      avgDailyUsableSunlightHours: json['avgDailyUsableSunlightHours'],
      yearlyUsableSunlightHoursRaw: json['yearlyUsableSunlightHoursRaw'],
      adjustedYearlyUsableSunlightHours: json['adjustedYearlyUsableSunlightHours'],
    );
}

class SolarpotentialRequest {
  double lat;
  double lon;

  SolarpotentialRequest({
    required this.lat,
    required this.lon,
  });

  Map<String, dynamic> toJson() => {
      'lat': lat,
      'lon': lon,
    };
}
