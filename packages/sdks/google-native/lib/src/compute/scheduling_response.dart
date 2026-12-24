// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration_response.dart';
import 'scheduling_graceful_shutdown_response.dart';
import 'scheduling_node_affinity_response.dart';

/// Sets the scheduling options for an Instance.
class const SchedulingResponse({
  /// Specifies whether the instance should be automatically restarted if it is terminated by Compute Engine (not terminated by a user). You can only set the automatic restart option for standard instances. Preemptible instances cannot be automatically restarted. By default, this is set to true so an instance is automatically restarted if it is terminated by Compute Engine.
  required final pulumi.Input<bool> automaticRestart,

  /// Specifies the availability domain (AD), which this instance should be scheduled on. The AD belongs to the spread GroupPlacementPolicy resource policy that has been assigned to the instance. Specify a value between 1-max count of availability domains in your GroupPlacementPolicy. See go/placement-policy-extension for more details.
  required final pulumi.Input<int> availabilityDomain,

  /// Current number of vCPUs available for VM. 0 or unset means default vCPUs of the current machine type.
  required final pulumi.Input<int> currentCpus,

  /// Current amount of memory (in MB) available for VM. 0 or unset means default amount of memory of the current machine type.
  required final pulumi.Input<String> currentMemoryMb,
  required final pulumi.Input<SchedulingGracefulShutdownResponse>
  gracefulShutdown,

  /// Specify the time in seconds for host error detection, the value must be within the range of [90, 330] with the increment of 30, if unset, the default behavior of host error recovery will be used.
  required final pulumi.Input<int> hostErrorTimeoutSeconds,

  /// Specifies the termination action for the instance.
  required final pulumi.Input<String> instanceTerminationAction,

  /// Defines whether the instance is tolerant of higher cpu latency. This can only be set during instance creation, or when the instance is not currently running. It must not be set if the preemptible option is also set.
  required final pulumi.Input<bool> latencyTolerant,

  /// Specifies the maximum amount of time a Local Ssd Vm should wait while recovery of the Local Ssd state is attempted. Its value should be in between 0 and 168 hours with hour granularity and the default value being 1 hour.
  required final pulumi.Input<DurationResponse> localSsdRecoveryTimeout,

  /// An opaque location hint used to place the instance close to other resources. This field is for use by internal tools that use the public API.
  required final pulumi.Input<String> locationHint,

  /// Specifies the number of hours after VM instance creation where the VM won't be scheduled for maintenance.
  required final pulumi.Input<int> maintenanceFreezeDurationHours,

  /// Specifies the frequency of planned maintenance events. The accepted values are: `PERIODIC`.
  required final pulumi.Input<String> maintenanceInterval,

  /// Specifies the max run duration for the given instance. If specified, the instance termination action will be performed at the end of the run duration.
  required final pulumi.Input<DurationResponse> maxRunDuration,

  /// The minimum number of virtual CPUs this instance will consume when running on a sole-tenant node.
  required final pulumi.Input<int> minNodeCpus,

  /// A set of node affinity and anti-affinity configurations. Refer to Configuring node affinity for more information. Overrides reservationAffinity.
  required final pulumi.Input<List<SchedulingNodeAffinityResponse>>
  nodeAffinities,

  /// Defines the maintenance behavior for this instance. For standard instances, the default behavior is MIGRATE. For preemptible instances, the default and only possible behavior is TERMINATE. For more information, see Set VM host maintenance policy.
  required final pulumi.Input<String> onHostMaintenance,

  /// Defines whether the instance is preemptible. This can only be set during instance creation or while the instance is stopped and therefore, in a `TERMINATED` state. See Instance Life Cycle for more information on the possible instance states.
  required final pulumi.Input<bool> preemptible,

  /// Specifies the provisioning model of the instance.
  required final pulumi.Input<String> provisioningModel,

  /// Specifies the timestamp, when the instance will be terminated, in RFC3339 text format. If specified, the instance termination action will be performed at the termination time.
  required final pulumi.Input<String> terminationTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticRestart': automaticRestart,
      'availabilityDomain': availabilityDomain,
      'currentCpus': currentCpus,
      'currentMemoryMb': currentMemoryMb,
      'gracefulShutdown':
          pulumi.Input.mapInputValue<
            SchedulingGracefulShutdownResponse,
            Map<String, dynamic>
          >(gracefulShutdown, (value) => value.toMap()),
      'hostErrorTimeoutSeconds': hostErrorTimeoutSeconds,
      'instanceTerminationAction': instanceTerminationAction,
      'latencyTolerant': latencyTolerant,
      'localSsdRecoveryTimeout':
          pulumi.Input.mapInputValue<DurationResponse, Map<String, dynamic>>(
            localSsdRecoveryTimeout,
            (value) => value.toMap(),
          ),
      'locationHint': locationHint,
      'maintenanceFreezeDurationHours': maintenanceFreezeDurationHours,
      'maintenanceInterval': maintenanceInterval,
      'maxRunDuration':
          pulumi.Input.mapInputValue<DurationResponse, Map<String, dynamic>>(
            maxRunDuration,
            (value) => value.toMap(),
          ),
      'minNodeCpus': minNodeCpus,
      'nodeAffinities':
          pulumi.Input.mapInputValue<
            List<SchedulingNodeAffinityResponse>,
            List<Map<String, dynamic>>
          >(
            nodeAffinities,
            (value) =>
                pulumi.Input.encodeList<
                  SchedulingNodeAffinityResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'onHostMaintenance': onHostMaintenance,
      'preemptible': preemptible,
      'provisioningModel': provisioningModel,
      'terminationTime': terminationTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticRestart: pulumi.decodeInput(
        map['automaticRestart'],
        pulumi.decodeBool,
      ),
      availabilityDomain: pulumi.decodeInput(
        map['availabilityDomain'],
        pulumi.decodeInt,
      ),
      currentCpus: pulumi.decodeInput(map['currentCpus'], pulumi.decodeInt),
      currentMemoryMb: pulumi.decodeInput(
        map['currentMemoryMb'],
        pulumi.decodeString,
      ),
      gracefulShutdown: pulumi.decodeObjectInput(
        map['gracefulShutdown'],
        SchedulingGracefulShutdownResponse.fromMap,
      ),
      hostErrorTimeoutSeconds: pulumi.decodeInput(
        map['hostErrorTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      instanceTerminationAction: pulumi.decodeInput(
        map['instanceTerminationAction'],
        pulumi.decodeString,
      ),
      latencyTolerant: pulumi.decodeInput(
        map['latencyTolerant'],
        pulumi.decodeBool,
      ),
      localSsdRecoveryTimeout: pulumi.decodeObjectInput(
        map['localSsdRecoveryTimeout'],
        DurationResponse.fromMap,
      ),
      locationHint: pulumi.decodeInput(
        map['locationHint'],
        pulumi.decodeString,
      ),
      maintenanceFreezeDurationHours: pulumi.decodeInput(
        map['maintenanceFreezeDurationHours'],
        pulumi.decodeInt,
      ),
      maintenanceInterval: pulumi.decodeInput(
        map['maintenanceInterval'],
        pulumi.decodeString,
      ),
      maxRunDuration: pulumi.decodeObjectInput(
        map['maxRunDuration'],
        DurationResponse.fromMap,
      ),
      minNodeCpus: pulumi.decodeInput(map['minNodeCpus'], pulumi.decodeInt),
      nodeAffinities: pulumi.decodeInput(
        map['nodeAffinities'],
        (value) => pulumi.decodeObjectList(
          value,
          SchedulingNodeAffinityResponse.fromMap,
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
      terminationTime: pulumi.decodeInput(
        map['terminationTime'],
        pulumi.decodeString,
      ),
    );
  }
}
