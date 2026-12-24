// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FleetDefaultClusterConfigSecurityPostureConfig({
  /// Sets which mode to use for Security Posture features.
  /// Possible values are: `DISABLED`, `BASIC`, `ENTERPRISE`.
  final pulumi.Input<String?>? mode,

  /// Sets which mode to use for vulnerability scanning.
  /// Possible values are: `VULNERABILITY_DISABLED`, `VULNERABILITY_BASIC`, `VULNERABILITY_ENTERPRISE`.
  final pulumi.Input<String?>? vulnerabilityMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'vulnerabilityMode': ?vulnerabilityMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      vulnerabilityMode: pulumi.decodeOptionalInput(
        map['vulnerabilityMode'],
        pulumi.decodeString,
      ),
    );
  }
}
