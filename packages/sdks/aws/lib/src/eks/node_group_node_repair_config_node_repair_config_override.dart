// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NodeGroupNodeRepairConfigNodeRepairConfigOverride({
  /// Minimum time in minutes to wait before attempting to repair a node with the specified `nodeMonitoringCondition` and `nodeUnhealthyReason`.
  required final pulumi.Input<int> minRepairWaitTimeMins,

  /// Unhealthy condition reported by the node monitoring agent that this override applies to.
  required final pulumi.Input<String> nodeMonitoringCondition,

  /// Reason reported by the node monitoring agent that this override applies to.
  required final pulumi.Input<String> nodeUnhealthyReason,

  /// Repair action to take for nodes when all of the specified conditions are met. Valid values are defined by the EKS API.
  required final pulumi.Input<String> repairAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minRepairWaitTimeMins': minRepairWaitTimeMins,
      'nodeMonitoringCondition': nodeMonitoringCondition,
      'nodeUnhealthyReason': nodeUnhealthyReason,
      'repairAction': repairAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minRepairWaitTimeMins: pulumi.decodeInput(
        map['minRepairWaitTimeMins'],
        pulumi.decodeInt,
      ),
      nodeMonitoringCondition: pulumi.decodeInput(
        map['nodeMonitoringCondition'],
        pulumi.decodeString,
      ),
      nodeUnhealthyReason: pulumi.decodeInput(
        map['nodeUnhealthyReason'],
        pulumi.decodeString,
      ),
      repairAction: pulumi.decodeInput(
        map['repairAction'],
        pulumi.decodeString,
      ),
    );
  }
}
