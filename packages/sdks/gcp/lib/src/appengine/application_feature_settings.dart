// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationFeatureSettings({
  /// Set to false to use the legacy health check instead of the readiness
  /// and liveness checks.
  required final pulumi.Input<bool> splitHealthChecks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'splitHealthChecks': splitHealthChecks};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      splitHealthChecks: pulumi.decodeInput(
        map['splitHealthChecks'],
        pulumi.decodeBool,
      ),
    );
  }
}
