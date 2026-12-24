// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// RollingUpdateStatefulSetStrategy is used to communicate parameter for RollingUpdateStatefulSetStrategyType.
class const RollingUpdateStatefulSetStrategyPatchAppsV1beta2({
  /// Partition indicates the ordinal at which the StatefulSet should be partitioned. Default value is 0.
  final pulumi.Input<int?>? partition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'partition': ?partition};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partition: pulumi.decodeOptionalInput(map['partition'], pulumi.decodeInt),
    );
  }
}
