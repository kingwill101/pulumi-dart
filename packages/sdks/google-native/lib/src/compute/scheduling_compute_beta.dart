// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration_compute_beta.dart';
import 'scheduling_instance_termination_action_compute_beta.dart';
import 'scheduling_maintenance_interval_compute_beta.dart';
import 'scheduling_node_affinity_compute_beta.dart';
import 'scheduling_on_host_maintenance_compute_beta.dart';
import 'scheduling_provisioning_model_compute_beta.dart';

/// Sets the scheduling options for an Instance.
class const SchedulingComputeBeta({
  /// Specifies whether the instance should be automatically restarted if it is terminated by Compute Engine (not terminated by a user). You can only set the automatic restart option for standard instances. Preemptible instances cannot be automatically restarted. By default, this is set to true so an instance is automatically restarted if it is terminated by Compute Engine.
  final pulumi.Input<bool?>? automaticRestart,

  /// Specify the time in seconds for host error detection, the value must be within the range of [90, 330] with the increment of 30, if unset, the default behavior of host error recovery will be used.
  final pulumi.Input<int?>? hostErrorTimeoutSeconds,

  /// Specifies the termination action for the instance.
  final pulumi.Input<SchedulingInstanceTerminationActionComputeBeta?>?
  instanceTerminationAction,

  /// Specifies the maximum amount of time a Local Ssd Vm should wait while recovery of the Local Ssd state is attempted. Its value should be in between 0 and 168 hours with hour granularity and the default value being 1 hour.
  final pulumi.Input<DurationComputeBeta?>? localSsdRecoveryTimeout,

  /// An opaque location hint used to place the instance close to other resources. This field is for use by internal tools that use the public API.
  final pulumi.Input<String?>? locationHint,

  /// Specifies the number of hours after VM instance creation where the VM won't be scheduled for maintenance.
  final pulumi.Input<int?>? maintenanceFreezeDurationHours,

  /// Specifies the frequency of planned maintenance events. The accepted values are: `PERIODIC`.
  final pulumi.Input<SchedulingMaintenanceIntervalComputeBeta?>?
  maintenanceInterval,

  /// Specifies the max run duration for the given instance. If specified, the instance termination action will be performed at the end of the run duration.
  final pulumi.Input<DurationComputeBeta?>? maxRunDuration,

  /// The minimum number of virtual CPUs this instance will consume when running on a sole-tenant node.
  final pulumi.Input<int?>? minNodeCpus,

  /// A set of node affinity and anti-affinity configurations. Refer to Configuring node affinity for more information. Overrides reservationAffinity.
  final pulumi.Input<List<SchedulingNodeAffinityComputeBeta>?>? nodeAffinities,

  /// Defines the maintenance behavior for this instance. For standard instances, the default behavior is MIGRATE. For preemptible instances, the default and only possible behavior is TERMINATE. For more information, see Set VM host maintenance policy.
  final pulumi.Input<SchedulingOnHostMaintenanceComputeBeta?>?
  onHostMaintenance,

  /// Defines whether the instance is preemptible. This can only be set during instance creation or while the instance is stopped and therefore, in a `TERMINATED` state. See Instance Life Cycle for more information on the possible instance states.
  final pulumi.Input<bool?>? preemptible,

  /// Specifies the provisioning model of the instance.
  final pulumi.Input<SchedulingProvisioningModelComputeBeta?>?
  provisioningModel,

  /// Specifies the timestamp, when the instance will be terminated, in RFC3339 text format. If specified, the instance termination action will be performed at the termination time.
  final pulumi.Input<String?>? terminationTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticRestart': ?automaticRestart,
      'hostErrorTimeoutSeconds': ?hostErrorTimeoutSeconds,
      'instanceTerminationAction':
          ?pulumi.Input.mapOptionalInputValue<
            SchedulingInstanceTerminationActionComputeBeta,
            String
          >(instanceTerminationAction, (value) => value.wireValue),
      'localSsdRecoveryTimeout':
          ?pulumi.Input.mapOptionalInputValue<
            DurationComputeBeta,
            Map<String, dynamic>
          >(localSsdRecoveryTimeout, (value) => value.toMap()),
      'locationHint': ?locationHint,
      'maintenanceFreezeDurationHours': ?maintenanceFreezeDurationHours,
      'maintenanceInterval':
          ?pulumi.Input.mapOptionalInputValue<
            SchedulingMaintenanceIntervalComputeBeta,
            String
          >(maintenanceInterval, (value) => value.wireValue),
      'maxRunDuration':
          ?pulumi.Input.mapOptionalInputValue<
            DurationComputeBeta,
            Map<String, dynamic>
          >(maxRunDuration, (value) => value.toMap()),
      'minNodeCpus': ?minNodeCpus,
      'nodeAffinities':
          ?pulumi.Input.mapOptionalInputValue<
            List<SchedulingNodeAffinityComputeBeta>,
            List<Map<String, dynamic>>
          >(
            nodeAffinities,
            (value) =>
                pulumi.Input.encodeList<
                  SchedulingNodeAffinityComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'onHostMaintenance':
          ?pulumi.Input.mapOptionalInputValue<
            SchedulingOnHostMaintenanceComputeBeta,
            String
          >(onHostMaintenance, (value) => value.wireValue),
      'preemptible': ?preemptible,
      'provisioningModel':
          ?pulumi.Input.mapOptionalInputValue<
            SchedulingProvisioningModelComputeBeta,
            String
          >(provisioningModel, (value) => value.wireValue),
      'terminationTime': ?terminationTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticRestart: pulumi.decodeOptionalInput(
        map['automaticRestart'],
        pulumi.decodeBool,
      ),
      hostErrorTimeoutSeconds: pulumi.decodeOptionalInput(
        map['hostErrorTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      instanceTerminationAction: pulumi.decodeEnumOptionalInput(
        map['instanceTerminationAction'],
        SchedulingInstanceTerminationActionComputeBeta.fromValue,
      ),
      localSsdRecoveryTimeout: pulumi.decodeOptionalObjectInput(
        map['localSsdRecoveryTimeout'],
        DurationComputeBeta.fromMap,
      ),
      locationHint: pulumi.decodeOptionalInput(
        map['locationHint'],
        pulumi.decodeString,
      ),
      maintenanceFreezeDurationHours: pulumi.decodeOptionalInput(
        map['maintenanceFreezeDurationHours'],
        pulumi.decodeInt,
      ),
      maintenanceInterval: pulumi.decodeEnumOptionalInput(
        map['maintenanceInterval'],
        SchedulingMaintenanceIntervalComputeBeta.fromValue,
      ),
      maxRunDuration: pulumi.decodeOptionalObjectInput(
        map['maxRunDuration'],
        DurationComputeBeta.fromMap,
      ),
      minNodeCpus: pulumi.decodeOptionalInput(
        map['minNodeCpus'],
        pulumi.decodeInt,
      ),
      nodeAffinities: pulumi.decodeOptionalInput(
        map['nodeAffinities'],
        (value) => pulumi.decodeObjectList(
          value,
          SchedulingNodeAffinityComputeBeta.fromMap,
        ),
      ),
      onHostMaintenance: pulumi.decodeEnumOptionalInput(
        map['onHostMaintenance'],
        SchedulingOnHostMaintenanceComputeBeta.fromValue,
      ),
      preemptible: pulumi.decodeOptionalInput(
        map['preemptible'],
        pulumi.decodeBool,
      ),
      provisioningModel: pulumi.decodeEnumOptionalInput(
        map['provisioningModel'],
        SchedulingProvisioningModelComputeBeta.fromValue,
      ),
      terminationTime: pulumi.decodeOptionalInput(
        map['terminationTime'],
        pulumi.decodeString,
      ),
    );
  }
}
