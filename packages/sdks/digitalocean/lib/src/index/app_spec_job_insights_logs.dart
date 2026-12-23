// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class AppSpecJobInsightsLogs {
  /// Whether runtime logs are collected for the component.
  final pulumi.Input<bool?>? enabled;

  /// Creates a new [AppSpecJobInsightsLogs].
  /// [enabled] Whether runtime logs are collected for the component.
  const AppSpecJobInsightsLogs({
    this.enabled,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
    };
  }

  factory AppSpecJobInsightsLogs.fromMap(Map<String, dynamic> map) {
    return AppSpecJobInsightsLogs(
      enabled: (() { final guardedValue = map['enabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
    );
  }
}
