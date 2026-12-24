// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNodeGroupWarmPoolConfig({
  /// Maximum number of instances allowed to be in the warm pool combined with the Auto Scaling group.
  required final pulumi.Input<int> maxGroupPreparedCapacity,

  /// Minimum number of instances maintained in the warm pool.
  required final pulumi.Input<int> minSize,

  /// Instance state that warm pool instances are transitioned to.
  required final pulumi.Input<String> poolState,

  /// Whether instances in the Auto Scaling group are returned to the warm pool on scale in.
  required final pulumi.Input<bool> reuseOnScaleIn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxGroupPreparedCapacity': maxGroupPreparedCapacity,
      'minSize': minSize,
      'poolState': poolState,
      'reuseOnScaleIn': reuseOnScaleIn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxGroupPreparedCapacity: pulumi.decodeInput(
        map['maxGroupPreparedCapacity'],
        pulumi.decodeInt,
      ),
      minSize: pulumi.decodeInput(map['minSize'], pulumi.decodeInt),
      poolState: pulumi.decodeInput(map['poolState'], pulumi.decodeString),
      reuseOnScaleIn: pulumi.decodeInput(
        map['reuseOnScaleIn'],
        pulumi.decodeBool,
      ),
    );
  }
}
