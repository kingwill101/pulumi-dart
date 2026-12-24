// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GameServerGroupAutoScalingPolicyTargetTrackingConfiguration({
  /// Desired value to use with a game server group target-based scaling policy.
  required final pulumi.Input<double> targetValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'targetValue': targetValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetValue: pulumi.decodeInput(map['targetValue'], pulumi.decodeNumber),
    );
  }
}
