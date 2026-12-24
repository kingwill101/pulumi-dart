// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// UpgradeStatus provides status information for each upgrade.
class const ClusterUpgradeUpgradeStatusResponseGkehubV1alpha({
  /// Status code of the upgrade.
  required final pulumi.Input<String> code,

  /// Reason for this status.
  required final pulumi.Input<String> reason,

  /// Last timestamp the status was updated.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'reason': reason,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      reason: pulumi.decodeInput(map['reason'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
