// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SecurityPostureConfig defines the flags needed to enable/disable features for the Security Posture API.
class const SecurityPostureConfigResponseContainerV1beta1({
  /// Sets which mode to use for Security Posture features.
  required final pulumi.Input<String> mode,

  /// Sets which mode to use for vulnerability scanning.
  required final pulumi.Input<String> vulnerabilityMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': mode,
      'vulnerabilityMode': vulnerabilityMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      vulnerabilityMode: pulumi.decodeInput(
        map['vulnerabilityMode'],
        pulumi.decodeString,
      ),
    );
  }
}
