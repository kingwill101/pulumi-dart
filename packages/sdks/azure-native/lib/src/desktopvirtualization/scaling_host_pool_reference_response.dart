// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Scaling plan reference to hostpool.
class const ScalingHostPoolReferenceResponse({
  /// Arm path of referenced hostpool.
  final pulumi.Input<String?>? hostPoolArmPath,

  /// Is the scaling plan enabled for this hostpool.
  final pulumi.Input<bool?>? scalingPlanEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostPoolArmPath': ?hostPoolArmPath,
      'scalingPlanEnabled': ?scalingPlanEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostPoolArmPath: pulumi.decodeOptionalInput(
        map['hostPoolArmPath'],
        pulumi.decodeString,
      ),
      scalingPlanEnabled: pulumi.decodeOptionalInput(
        map['scalingPlanEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
