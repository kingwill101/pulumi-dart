// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AttachedClusterSecurityPostureConfig({
  /// Sets the mode of the Kubernetes security posture API's workload vulnerability scanning.
  /// Possible values are: `VULNERABILITY_DISABLED`, `VULNERABILITY_ENTERPRISE`.
  required final pulumi.Input<String> vulnerabilityMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vulnerabilityMode': vulnerabilityMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vulnerabilityMode: pulumi.decodeInput(
        map['vulnerabilityMode'],
        pulumi.decodeString,
      ),
    );
  }
}
