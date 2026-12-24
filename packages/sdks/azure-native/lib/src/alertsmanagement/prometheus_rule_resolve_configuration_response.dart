// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the Prometheus alert rule configuration.
class const PrometheusRuleResolveConfigurationResponse({
  /// Enable alert auto-resolution.
  final pulumi.Input<bool?>? autoResolved,

  /// Alert auto-resolution timeout.
  final pulumi.Input<String?>? timeToResolve,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoResolved': ?autoResolved,
      'timeToResolve': ?timeToResolve,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoResolved: pulumi.decodeOptionalInput(
        map['autoResolved'],
        pulumi.decodeBool,
      ),
      timeToResolve: pulumi.decodeOptionalInput(
        map['timeToResolve'],
        pulumi.decodeString,
      ),
    );
  }
}
