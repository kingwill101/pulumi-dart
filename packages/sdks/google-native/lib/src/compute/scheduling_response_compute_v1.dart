// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration_response_compute_v1.dart';
import 'scheduling_node_affinity_response_compute_v1.dart';

/// Sets the scheduling options for an Instance.
class const SchedulingResponseComputeV1({
  /// Specifies whether the instance should be automatically restarted if it is terminated by Compute Engine (not terminated by a user). You can only set the automatic restart option for standard instances. Preemptible instances cannot be automatically restarted. By default, this is set to true so an instance is automatically restarted if it is terminated by Compute Engine.
  required final pulumi.Input<bool> automaticRestart,

  /// Specifies the termination action for the instance.
  required final pulumi.Input<String> instanceTerminationAction,

  /// Specifies the maximum amount of time a Local Ssd Vm should wait while recovery of the Local Ssd state is attempted. Its value should be in between 0 and 168 hours with hour granularity and the default value being 1 hour.
  required final pulumi.Input<DurationResponseComputeV1>
  localSsdRecoveryTimeout,

  /// An opaque location hint used to place the instance close to other resources. This field is for use by internal tools that use the public API.
  required final pulumi.Input<String> locationHint,

  /// The minimum number of virtual CPUs this instance will consume when running on a sole-tenant node.
  required final pulumi.Input<int> minNodeCpus,

  /// A set of node affinity and anti-affinity configurations. Refer to Configuring node affinity for more information. Overrides reservationAffinity.
  required final pulumi.Input<List<SchedulingNodeAffinityResponseComputeV1>>
  nodeAffinities,

  /// Defines the maintenance behavior for this instance. For standard instances, the default behavior is MIGRATE. For preemptible instances, the default and only possible behavior is TERMINATE. For more information, see Set VM host maintenance policy.
  required final pulumi.Input<String> onHostMaintenance,

  /// Defines whether the instance is preemptible. This can only be set during instance creation or while the instance is stopped and therefore, in a `TERMINATED` state. See Instance Life Cycle for more information on the possible instance states.
  required final pulumi.Input<bool> preemptible,

  /// Specifies the provisioning model of the instance.
  required final pulumi.Input<String> provisioningModel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticRestart': automaticRestart,
      'instanceTerminationAction': instanceTerminationAction,
      'localSsdRecoveryTimeout':
          pulumi.Input.mapInputValue<
            DurationResponseComputeV1,
            Map<String, dynamic>
          >(localSsdRecoveryTimeout, (value) => value.toMap()),
      'locationHint': locationHint,
      'minNodeCpus': minNodeCpus,
      'nodeAffinities':
          pulumi.Input.mapInputValue<
            List<SchedulingNodeAffinityResponseComputeV1>,
            List<Map<String, dynamic>>
          >(
            nodeAffinities,
            (value) =>
                pulumi.Input.encodeList<
                  SchedulingNodeAffinityResponseComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'onHostMaintenance': onHostMaintenance,
      'preemptible': preemptible,
      'provisioningModel': provisioningModel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticRestart: pulumi.decodeInput(
        map['automaticRestart'],
        pulumi.decodeBool,
      ),
      instanceTerminationAction: pulumi.decodeInput(
        map['instanceTerminationAction'],
        pulumi.decodeString,
      ),
      localSsdRecoveryTimeout: pulumi.decodeObjectInput(
        map['localSsdRecoveryTimeout'],
        DurationResponseComputeV1.fromMap,
      ),
      locationHint: pulumi.decodeInput(
        map['locationHint'],
        pulumi.decodeString,
      ),
      minNodeCpus: pulumi.decodeInput(map['minNodeCpus'], pulumi.decodeInt),
      nodeAffinities: pulumi.decodeInput(
        map['nodeAffinities'],
        (value) => pulumi.decodeObjectList(
          value,
          SchedulingNodeAffinityResponseComputeV1.fromMap,
        ),
      ),
      onHostMaintenance: pulumi.decodeInput(
        map['onHostMaintenance'],
        pulumi.decodeString,
      ),
      preemptible: pulumi.decodeInput(map['preemptible'], pulumi.decodeBool),
      provisioningModel: pulumi.decodeInput(
        map['provisioningModel'],
        pulumi.decodeString,
      ),
    );
  }
}
