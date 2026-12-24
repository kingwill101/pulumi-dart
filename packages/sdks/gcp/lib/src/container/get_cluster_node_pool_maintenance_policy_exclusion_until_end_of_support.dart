// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolMaintenancePolicyExclusionUntilEndOfSupport({
  /// Whether to enable the maintenance exclusion until the end of support for this NodePool.
  required final pulumi.Input<bool> enabled,

  /// End time of the maintenance exclusion.
  required final pulumi.Input<String> endTime,

  /// Start time of the maintenance exclusion.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'endTime': endTime,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
