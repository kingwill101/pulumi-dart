// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolUpgradeSetting({
  /// The amount of time in minutes to wait on eviction of pods and graceful termination per node. This eviction wait time honors waiting on pod disruption budgets. If this time is exceeded, the upgrade fails.
  required final pulumi.Input<int> drainTimeoutInMinutes,

  /// The maximum number or percentage of nodes which will be added to the Node Pool size during an upgrade.
  required final pulumi.Input<String> maxSurge,

  /// The maximum number or percentage of nodes which can be unavailable during the upgrade.
  required final pulumi.Input<String> maxUnavailable,

  /// The amount of time in minutes to wait after draining a node and before reimaging it and moving on to next node.
  required final pulumi.Input<int> nodeSoakDurationInMinutes,

  /// The action when a node is undrainable during upgrade. Possible values are `Cordon` and `Schedule`.
  required final pulumi.Input<String> undrainableNodeBehavior,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'drainTimeoutInMinutes': drainTimeoutInMinutes,
      'maxSurge': maxSurge,
      'maxUnavailable': maxUnavailable,
      'nodeSoakDurationInMinutes': nodeSoakDurationInMinutes,
      'undrainableNodeBehavior': undrainableNodeBehavior,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      drainTimeoutInMinutes: pulumi.decodeInput(
        map['drainTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      maxSurge: pulumi.decodeInput(map['maxSurge'], pulumi.decodeString),
      maxUnavailable: pulumi.decodeInput(
        map['maxUnavailable'],
        pulumi.decodeString,
      ),
      nodeSoakDurationInMinutes: pulumi.decodeInput(
        map['nodeSoakDurationInMinutes'],
        pulumi.decodeInt,
      ),
      undrainableNodeBehavior: pulumi.decodeInput(
        map['undrainableNodeBehavior'],
        pulumi.decodeString,
      ),
    );
  }
}
