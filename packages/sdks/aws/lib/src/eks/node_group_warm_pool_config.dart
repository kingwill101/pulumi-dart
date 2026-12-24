// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NodeGroupWarmPoolConfig({
  /// Maximum number of instances that are allowed to be in the warm pool combined with the Auto Scaling group. Use `-1` to specify an unlimited capacity.
  final pulumi.Input<int?>? maxGroupPreparedCapacity,

  /// Minimum number of instances to maintain in the warm pool. Defaults to `0`.
  final pulumi.Input<int?>? minSize,

  /// Instance state to transition warm pool instances to. Valid values: `STOPPED`, `RUNNING`, `HIBERNATED`. Defaults to `STOPPED`.
  final pulumi.Input<String?>? poolState,

  /// Whether to return instances in the Auto Scaling group to the warm pool on scale in. Not supported on Bottlerocket. Defaults to `false`.
  final pulumi.Input<bool?>? reuseOnScaleIn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxGroupPreparedCapacity': ?maxGroupPreparedCapacity,
      'minSize': ?minSize,
      'poolState': ?poolState,
      'reuseOnScaleIn': ?reuseOnScaleIn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxGroupPreparedCapacity: pulumi.decodeOptionalInput(
        map['maxGroupPreparedCapacity'],
        pulumi.decodeInt,
      ),
      minSize: pulumi.decodeOptionalInput(map['minSize'], pulumi.decodeInt),
      poolState: pulumi.decodeOptionalInput(
        map['poolState'],
        pulumi.decodeString,
      ),
      reuseOnScaleIn: pulumi.decodeOptionalInput(
        map['reuseOnScaleIn'],
        pulumi.decodeBool,
      ),
    );
  }
}
