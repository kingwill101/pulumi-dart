// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetAppSpecJobInsightsLogs {
  /// Whether to automatically deploy images pushed to DOCR.
  final pulumi.Input<bool?>? enabled;

  /// Creates a new [GetAppSpecJobInsightsLogs].
  /// [enabled] Whether to automatically deploy images pushed to DOCR.
  const GetAppSpecJobInsightsLogs({
    this.enabled,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
    };
  }

  factory GetAppSpecJobInsightsLogs.fromMap(Map<String, dynamic> map) {
    return GetAppSpecJobInsightsLogs(
      enabled: (() { final guardedValue = map['enabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
    );
  }
}
