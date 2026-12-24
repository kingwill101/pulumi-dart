// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies a metric to load balance a service during runtime.
class const ScalingPolicyResponse({
  /// Specifies the mechanism associated with this scaling policy
  required final pulumi.Input<dynamic> scalingMechanism,

  /// Specifies the trigger associated with this scaling policy.
  required final pulumi.Input<dynamic> scalingTrigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scalingMechanism': scalingMechanism,
      'scalingTrigger': scalingTrigger,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scalingMechanism: pulumi.decodeInput(
        map['scalingMechanism'],
        (value) => value,
      ),
      scalingTrigger: pulumi.decodeInput(
        map['scalingTrigger'],
        (value) => value,
      ),
    );
  }
}
