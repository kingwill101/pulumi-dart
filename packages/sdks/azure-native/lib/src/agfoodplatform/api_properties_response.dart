// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Api properties.
class const ApiPropertiesResponse({
  /// Interval in minutes for which the weather data for the api needs to be refreshed.
  final pulumi.Input<int?>? apiFreshnessTimeInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiFreshnessTimeInMinutes': ?apiFreshnessTimeInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiFreshnessTimeInMinutes: pulumi.decodeOptionalInput(
        map['apiFreshnessTimeInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
