// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Deprecated.
class const AvailableVersionResponse({
  /// Reason for availability.
  required final pulumi.Input<String> reason,

  /// Kubernetes version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'reason': reason, 'version': version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reason: pulumi.decodeInput(map['reason'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
