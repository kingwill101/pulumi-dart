// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_workload_compute_instance_restore_properties_scheduling_local_ssd_recovery_timeout.dart';
import 'restore_workload_compute_instance_restore_properties_scheduling_max_run_duration.dart';
import 'restore_workload_compute_instance_restore_properties_scheduling_node_affinity.dart';

class const RestoreWorkloadComputeInstanceRestorePropertiesScheduling({
  /// (Optional)
  final pulumi.Input<bool?>? automaticRestart,

  /// Possible values are: `INSTANCE_TERMINATION_ACTION_UNSPECIFIED`, `DELETE`, `STOP`.
  final pulumi.Input<String?>? instanceTerminationAction,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    RestoreWorkloadComputeInstanceRestorePropertiesSchedulingLocalSsdRecoveryTimeout?
  >?
  localSsdRecoveryTimeout,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    RestoreWorkloadComputeInstanceRestorePropertiesSchedulingMaxRunDuration?
  >?
  maxRunDuration,

  /// (Optional)
  final pulumi.Input<int?>? minNodeCpus,

  /// Structure is documented below.
  final pulumi.Input<
    List<RestoreWorkloadComputeInstanceRestorePropertiesSchedulingNodeAffinity>?
  >?
  nodeAffinities,

  /// Possible values are: `ON_HOST_MAINTENANCE_UNSPECIFIED`, `TERMINATE`, `MIGRATE`.
  final pulumi.Input<String?>? onHostMaintenance,

  /// (Optional)
  final pulumi.Input<bool?>? preemptible,

  /// Possible values are: `PROVISIONING_MODEL_UNSPECIFIED`, `STANDARD`, `SPOT`.
  final pulumi.Input<String?>? provisioningModel,

  /// (Optional)
  final pulumi.Input<String?>? terminationTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticRestart': ?automaticRestart,
      'instanceTerminationAction': ?instanceTerminationAction,
      'localSsdRecoveryTimeout':
          ?pulumi.Input.mapOptionalInputValue<
            RestoreWorkloadComputeInstanceRestorePropertiesSchedulingLocalSsdRecoveryTimeout,
            Map<String, dynamic>
          >(localSsdRecoveryTimeout, (value) => value.toMap()),
      'maxRunDuration':
          ?pulumi.Input.mapOptionalInputValue<
            RestoreWorkloadComputeInstanceRestorePropertiesSchedulingMaxRunDuration,
            Map<String, dynamic>
          >(maxRunDuration, (value) => value.toMap()),
      'minNodeCpus': ?minNodeCpus,
      'nodeAffinities':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RestoreWorkloadComputeInstanceRestorePropertiesSchedulingNodeAffinity
            >,
            List<Map<String, dynamic>>
          >(
            nodeAffinities,
            (value) =>
                pulumi.Input.encodeList<
                  RestoreWorkloadComputeInstanceRestorePropertiesSchedulingNodeAffinity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'onHostMaintenance': ?onHostMaintenance,
      'preemptible': ?preemptible,
      'provisioningModel': ?provisioningModel,
      'terminationTime': ?terminationTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticRestart: pulumi.decodeOptionalInput(
        map['automaticRestart'],
        pulumi.decodeBool,
      ),
      instanceTerminationAction: pulumi.decodeOptionalInput(
        map['instanceTerminationAction'],
        pulumi.decodeString,
      ),
      localSsdRecoveryTimeout: pulumi.decodeOptionalObjectInput(
        map['localSsdRecoveryTimeout'],
        RestoreWorkloadComputeInstanceRestorePropertiesSchedulingLocalSsdRecoveryTimeout
            .fromMap,
      ),
      maxRunDuration: pulumi.decodeOptionalObjectInput(
        map['maxRunDuration'],
        RestoreWorkloadComputeInstanceRestorePropertiesSchedulingMaxRunDuration
            .fromMap,
      ),
      minNodeCpus: pulumi.decodeOptionalInput(
        map['minNodeCpus'],
        pulumi.decodeInt,
      ),
      nodeAffinities: pulumi.decodeOptionalInput(
        map['nodeAffinities'],
        (value) => pulumi.decodeObjectList(
          value,
          RestoreWorkloadComputeInstanceRestorePropertiesSchedulingNodeAffinity
              .fromMap,
        ),
      ),
      onHostMaintenance: pulumi.decodeOptionalInput(
        map['onHostMaintenance'],
        pulumi.decodeString,
      ),
      preemptible: pulumi.decodeOptionalInput(
        map['preemptible'],
        pulumi.decodeBool,
      ),
      provisioningModel: pulumi.decodeOptionalInput(
        map['provisioningModel'],
        pulumi.decodeString,
      ),
      terminationTime: pulumi.decodeOptionalInput(
        map['terminationTime'],
        pulumi.decodeString,
      ),
    );
  }
}
