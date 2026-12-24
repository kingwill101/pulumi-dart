// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduling_node_affinity_response_vmmigration_v1alpha1.dart';

/// Scheduling information for VM on maintenance/restart behaviour and node allocation in sole tenant nodes.
class const ComputeSchedulingResponseVmmigrationV1alpha1({
  required final pulumi.Input<bool> automaticRestart,

  /// The minimum number of virtual CPUs this instance will consume when running on a sole-tenant node. Ignored if no node_affinites are configured.
  required final pulumi.Input<int> minNodeCpus,

  /// A set of node affinity and anti-affinity configurations for sole tenant nodes.
  required final pulumi.Input<
    List<SchedulingNodeAffinityResponseVmmigrationV1alpha1>
  >
  nodeAffinities,

  /// How the instance should behave when the host machine undergoes maintenance that may temporarily impact instance performance.
  required final pulumi.Input<String> onHostMaintenance,

  /// Whether the Instance should be automatically restarted whenever it is terminated by Compute Engine (not terminated by user). This configuration is identical to `automaticRestart` field in Compute Engine create instance under scheduling. It was changed to an enum (instead of a boolean) to match the default value in Compute Engine which is automatic restart.
  required final pulumi.Input<String> restartType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticRestart': automaticRestart,
      'minNodeCpus': minNodeCpus,
      'nodeAffinities':
          pulumi.Input.mapInputValue<
            List<SchedulingNodeAffinityResponseVmmigrationV1alpha1>,
            List<Map<String, dynamic>>
          >(
            nodeAffinities,
            (value) =>
                pulumi.Input.encodeList<
                  SchedulingNodeAffinityResponseVmmigrationV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'onHostMaintenance': onHostMaintenance,
      'restartType': restartType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticRestart: pulumi.decodeInput(
        map['automaticRestart'],
        pulumi.decodeBool,
      ),
      minNodeCpus: pulumi.decodeInput(map['minNodeCpus'], pulumi.decodeInt),
      nodeAffinities: pulumi.decodeInput(
        map['nodeAffinities'],
        (value) => pulumi.decodeObjectList(
          value,
          SchedulingNodeAffinityResponseVmmigrationV1alpha1.fromMap,
        ),
      ),
      onHostMaintenance: pulumi.decodeInput(
        map['onHostMaintenance'],
        pulumi.decodeString,
      ),
      restartType: pulumi.decodeInput(map['restartType'], pulumi.decodeString),
    );
  }
}
