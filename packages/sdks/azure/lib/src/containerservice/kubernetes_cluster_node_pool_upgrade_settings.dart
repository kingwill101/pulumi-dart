// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterNodePoolUpgradeSettings({
  /// The amount of time in minutes to wait on eviction of pods and graceful termination per node. This eviction wait time honors waiting on pod disruption budgets. If this time is exceeded, the upgrade fails. Unsetting this after configuring it will force a new resource to be created.
  final pulumi.Input<int?>? drainTimeoutInMinutes,

  /// The maximum number or percentage of nodes which will be added to the Node Pool size during an upgrade.
  final pulumi.Input<String?>? maxSurge,

  /// The maximum number or percentage of nodes which can be unavailable during the upgrade.
  ///
  /// &gt; **Note:** Exactly one of `maxSurge` or `maxUnavailable` must be specified, unless `priority` is set to `Spot`. Spot node pools do not support `maxSurge` or `maxUnavailable`.
  final pulumi.Input<String?>? maxUnavailable,

  /// The amount of time in minutes to wait after draining a node and before reimaging and moving on to next node.
  final pulumi.Input<int?>? nodeSoakDurationInMinutes,

  /// Specifies the action when a node is undrainable during upgrade. Possible values are `Cordon` and `Schedule`. Unsetting this after configuring it will force a new resource to be created.
  final pulumi.Input<String?>? undrainableNodeBehavior,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'drainTimeoutInMinutes': ?drainTimeoutInMinutes,
      'maxSurge': ?maxSurge,
      'maxUnavailable': ?maxUnavailable,
      'nodeSoakDurationInMinutes': ?nodeSoakDurationInMinutes,
      'undrainableNodeBehavior': ?undrainableNodeBehavior,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      drainTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['drainTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      maxSurge: pulumi.decodeOptionalInput(
        map['maxSurge'],
        pulumi.decodeString,
      ),
      maxUnavailable: pulumi.decodeOptionalInput(
        map['maxUnavailable'],
        pulumi.decodeString,
      ),
      nodeSoakDurationInMinutes: pulumi.decodeOptionalInput(
        map['nodeSoakDurationInMinutes'],
        pulumi.decodeInt,
      ),
      undrainableNodeBehavior: pulumi.decodeOptionalInput(
        map['undrainableNodeBehavior'],
        pulumi.decodeString,
      ),
    );
  }
}
