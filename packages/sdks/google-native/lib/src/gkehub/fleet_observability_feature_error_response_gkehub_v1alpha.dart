// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// All error details of the fleet observability feature.
class const FleetObservabilityFeatureErrorResponseGkehubV1alpha({
  /// The code of the error.
  required final pulumi.Input<String> code,

  /// A human-readable description of the current status.
  required final pulumi.Input<String> description,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': code, 'description': description};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
    );
  }
}
