// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScalingPlanHostPool({
  /// The ID of the HostPool to assign the Scaling Plan to.
  required final pulumi.Input<String> hostpoolId,

  /// Specifies if the scaling plan is enabled or disabled for the HostPool.
  required final pulumi.Input<bool> scalingPlanEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostpoolId': hostpoolId,
      'scalingPlanEnabled': scalingPlanEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostpoolId: pulumi.decodeInput(map['hostpoolId'], pulumi.decodeString),
      scalingPlanEnabled: pulumi.decodeInput(
        map['scalingPlanEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
