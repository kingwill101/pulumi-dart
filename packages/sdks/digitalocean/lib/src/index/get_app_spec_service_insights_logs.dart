// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetAppSpecServiceInsightsLogs {
  /// Whether to automatically deploy images pushed to DOCR.
  final pulumi.Input<bool?>? enabled;

  /// Creates a new [GetAppSpecServiceInsightsLogs].
  /// [enabled] Whether to automatically deploy images pushed to DOCR.
  const GetAppSpecServiceInsightsLogs({
    this.enabled,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
    };
  }

  factory GetAppSpecServiceInsightsLogs.fromMap(Map<String, dynamic> map) {
    return GetAppSpecServiceInsightsLogs(
      enabled: (() { final guardedValue = map['enabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
    );
  }
}
