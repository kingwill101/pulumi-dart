// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_scheduling_on_host_maintenance.dart';
import 'compute_scheduling_restart_type.dart';
import 'scheduling_node_affinity.dart';

/// Scheduling information for VM on maintenance/restart behaviour and node allocation in sole tenant nodes.
class const ComputeScheduling({
  /// The minimum number of virtual CPUs this instance will consume when running on a sole-tenant node. Ignored if no node_affinites are configured.
  final pulumi.Input<int?>? minNodeCpus,

  /// A set of node affinity and anti-affinity configurations for sole tenant nodes.
  final pulumi.Input<List<SchedulingNodeAffinity>?>? nodeAffinities,

  /// How the instance should behave when the host machine undergoes maintenance that may temporarily impact instance performance.
  final pulumi.Input<ComputeSchedulingOnHostMaintenance?>? onHostMaintenance,

  /// Whether the Instance should be automatically restarted whenever it is terminated by Compute Engine (not terminated by user). This configuration is identical to `automaticRestart` field in Compute Engine create instance under scheduling. It was changed to an enum (instead of a boolean) to match the default value in Compute Engine which is automatic restart.
  final pulumi.Input<ComputeSchedulingRestartType?>? restartType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minNodeCpus': ?minNodeCpus,
      'nodeAffinities':
          ?pulumi.Input.mapOptionalInputValue<
            List<SchedulingNodeAffinity>,
            List<Map<String, dynamic>>
          >(
            nodeAffinities,
            (value) =>
                pulumi.Input.encodeList<
                  SchedulingNodeAffinity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'onHostMaintenance':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeSchedulingOnHostMaintenance,
            String
          >(onHostMaintenance, (value) => value.wireValue),
      'restartType':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeSchedulingRestartType,
            String
          >(restartType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minNodeCpus: pulumi.decodeOptionalInput(
        map['minNodeCpus'],
        pulumi.decodeInt,
      ),
      nodeAffinities: pulumi.decodeOptionalInput(
        map['nodeAffinities'],
        (value) =>
            pulumi.decodeObjectList(value, SchedulingNodeAffinity.fromMap),
      ),
      onHostMaintenance: pulumi.decodeEnumOptionalInput(
        map['onHostMaintenance'],
        ComputeSchedulingOnHostMaintenance.fromValue,
      ),
      restartType: pulumi.decodeEnumOptionalInput(
        map['restartType'],
        ComputeSchedulingRestartType.fromValue,
      ),
    );
  }
}
