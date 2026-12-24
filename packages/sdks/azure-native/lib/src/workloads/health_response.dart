// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource health details
class const HealthResponse({
  /// Health state of the resource
  required final pulumi.Input<String> healthState,

  /// Reasons impacting health state
  required final pulumi.Input<String> impactingReasons,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthState': healthState,
      'impactingReasons': impactingReasons,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthState: pulumi.decodeInput(map['healthState'], pulumi.decodeString),
      impactingReasons: pulumi.decodeInput(
        map['impactingReasons'],
        pulumi.decodeString,
      ),
    );
  }
}
