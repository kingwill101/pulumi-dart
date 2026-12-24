// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GKEUpgradeFeatureCondition describes the condition of the feature for GKE clusters at a certain point of time.
class const ClusterUpgradeGKEUpgradeFeatureConditionResponseGkehubV1alpha({
  /// Reason why the feature is in this status.
  required final pulumi.Input<String> reason,

  /// Status of the condition, one of True, False, Unknown.
  required final pulumi.Input<String> status,

  /// Type of the condition, for example, "ready".
  required final pulumi.Input<String> type,

  /// Last timestamp the condition was updated.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'reason': reason,
      'status': status,
      'type': type,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reason: pulumi.decodeInput(map['reason'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
