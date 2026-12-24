// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// FleetLifecycleState describes the state of a Fleet resource.
class const FleetLifecycleStateResponseGkehubV1alpha({
  /// The current state of the Fleet resource.
  required final pulumi.Input<String> code,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': code};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(code: pulumi.decodeInput(map['code'], pulumi.decodeString));
  }
}
