// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the horizontal auto scaling mechanism that adds or removes replicas (containers or container groups).
class const AddRemoveReplicaScalingMechanismResponse({
  /// Enumerates the mechanisms for auto scaling.
  /// Expected value is 'AddRemoveReplica'.
  required final pulumi.Input<String> kind,

  /// Maximum number of containers (scale up won't be performed above this number).
  required final pulumi.Input<int> maxCount,

  /// Minimum number of containers (scale down won't be performed below this number).
  required final pulumi.Input<int> minCount,

  /// Each time auto scaling is performed, this number of containers will be added or removed.
  required final pulumi.Input<int> scaleIncrement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'maxCount': maxCount,
      'minCount': minCount,
      'scaleIncrement': scaleIncrement,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      maxCount: pulumi.decodeInput(map['maxCount'], pulumi.decodeInt),
      minCount: pulumi.decodeInput(map['minCount'], pulumi.decodeInt),
      scaleIncrement: pulumi.decodeInput(
        map['scaleIncrement'],
        pulumi.decodeInt,
      ),
    );
  }
}
