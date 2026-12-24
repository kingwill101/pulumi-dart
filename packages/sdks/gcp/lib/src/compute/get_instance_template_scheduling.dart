// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_template_scheduling_graceful_shutdown.dart';
import 'get_instance_template_scheduling_local_ssd_recovery_timeout.dart';
import 'get_instance_template_scheduling_max_run_duration.dart';
import 'get_instance_template_scheduling_node_affinity.dart';
import 'get_instance_template_scheduling_on_instance_stop_action.dart';
import 'get_instance_template_scheduling_preemption_notice_duration.dart';

class const GetInstanceTemplateScheduling({
  /// Specifies whether the instance should be
  /// automatically restarted if it is terminated by Compute Engine (not
  /// terminated by a user). This defaults to true.
  required final pulumi.Input<bool> automaticRestart,

  /// Specifies the availability domain, which this instance should be scheduled on.
  required final pulumi.Input<int> availabilityDomain,

  /// Settings for the instance to perform a graceful shutdown.
  required final pulumi.Input<
    List<GetInstanceTemplateSchedulingGracefulShutdown>
  >
  gracefulShutdowns,

  /// Time in seconds for host error detection.
  required final pulumi.Input<int> hostErrorTimeoutSeconds,

  /// Describe the type of termination action for `SPOT` VM. Can be `STOP` or `DELETE`.  Read more on [here](https://cloud.google.com/compute/docs/instances/create-use-spot)
  required final pulumi.Input<String> instanceTerminationAction,

  /// Specifies the maximum amount of time a Local Ssd Vm should wait while
  /// recovery of the Local Ssd state is attempted. Its value should be in
  /// between 0 and 168 hours with hour granularity and the default value being 1
  /// hour.
  required final pulumi.Input<
    List<GetInstanceTemplateSchedulingLocalSsdRecoveryTimeout>
  >
  localSsdRecoveryTimeouts,

  /// Specifies the frequency of planned maintenance events. The accepted values are: PERIODIC
  required final pulumi.Input<String> maintenanceInterval,

  /// The timeout for new network connections to hosts.
  required final pulumi.Input<List<GetInstanceTemplateSchedulingMaxRunDuration>>
  maxRunDurations,

  /// Minimum number of cpus for the instance.
  required final pulumi.Input<int> minNodeCpus,

  /// Specifies node affinities or anti-affinities
  /// to determine which sole-tenant nodes your instances and managed instance
  /// groups will use as host systems. Read more on sole-tenant node creation
  /// [here](https://cloud.google.com/compute/docs/nodes/create-nodes).
  /// Structure documented below.
  required final pulumi.Input<List<GetInstanceTemplateSchedulingNodeAffinity>>
  nodeAffinities,

  /// Defines the maintenance behavior for this
  /// instance.
  required final pulumi.Input<String> onHostMaintenance,

  /// Defines the behaviour for instances with the instance_termination_action.
  required final pulumi.Input<
    List<GetInstanceTemplateSchedulingOnInstanceStopAction>
  >
  onInstanceStopActions,

  /// Allows instance to be preempted. This defaults to
  /// false. Read more on this
  /// [here](https://cloud.google.com/compute/docs/instances/preemptible).
  required final pulumi.Input<bool> preemptible,

  /// The duration of the notice that the instance will receive before it is preempted.
  required final pulumi.Input<
    List<GetInstanceTemplateSchedulingPreemptionNoticeDuration>
  >
  preemptionNoticeDurations,

  /// Describe the type of provisioning model for the instance. Can be `STANDARD`, `SPOT`, `FLEX_START`, or `RESERVATION_BOUND`.
  required final pulumi.Input<String> provisioningModel,

  /// Default is false and there will be 120 seconds between GCE ACPI G2 Soft Off and ACPI G3 Mechanical Off for Standard VMs and 30 seconds for Spot VMs.
  required final pulumi.Input<bool> skipGuestOsShutdown,

  /// Specifies the timestamp, when the instance will be terminated,
  /// in RFC3339 text format. If specified, the instance termination action
  /// will be performed at the termination time.
  required final pulumi.Input<String> terminationTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticRestart': automaticRestart,
      'availabilityDomain': availabilityDomain,
      'gracefulShutdowns':
          pulumi.Input.mapInputValue<
            List<GetInstanceTemplateSchedulingGracefulShutdown>,
            List<Map<String, dynamic>>
          >(
            gracefulShutdowns,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceTemplateSchedulingGracefulShutdown,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hostErrorTimeoutSeconds': hostErrorTimeoutSeconds,
      'instanceTerminationAction': instanceTerminationAction,
      'localSsdRecoveryTimeouts':
          pulumi.Input.mapInputValue<
            List<GetInstanceTemplateSchedulingLocalSsdRecoveryTimeout>,
            List<Map<String, dynamic>>
          >(
            localSsdRecoveryTimeouts,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceTemplateSchedulingLocalSsdRecoveryTimeout,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maintenanceInterval': maintenanceInterval,
      'maxRunDurations':
          pulumi.Input.mapInputValue<
            List<GetInstanceTemplateSchedulingMaxRunDuration>,
            List<Map<String, dynamic>>
          >(
            maxRunDurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceTemplateSchedulingMaxRunDuration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'minNodeCpus': minNodeCpus,
      'nodeAffinities':
          pulumi.Input.mapInputValue<
            List<GetInstanceTemplateSchedulingNodeAffinity>,
            List<Map<String, dynamic>>
          >(
            nodeAffinities,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceTemplateSchedulingNodeAffinity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'onHostMaintenance': onHostMaintenance,
      'onInstanceStopActions':
          pulumi.Input.mapInputValue<
            List<GetInstanceTemplateSchedulingOnInstanceStopAction>,
            List<Map<String, dynamic>>
          >(
            onInstanceStopActions,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceTemplateSchedulingOnInstanceStopAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'preemptible': preemptible,
      'preemptionNoticeDurations':
          pulumi.Input.mapInputValue<
            List<GetInstanceTemplateSchedulingPreemptionNoticeDuration>,
            List<Map<String, dynamic>>
          >(
            preemptionNoticeDurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceTemplateSchedulingPreemptionNoticeDuration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningModel': provisioningModel,
      'skipGuestOsShutdown': skipGuestOsShutdown,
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
      gracefulShutdowns: pulumi.decodeInput(
        map['gracefulShutdowns'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceTemplateSchedulingGracefulShutdown.fromMap,
        ),
      ),
      hostErrorTimeoutSeconds: pulumi.decodeInput(
        map['hostErrorTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      instanceTerminationAction: pulumi.decodeInput(
        map['instanceTerminationAction'],
        pulumi.decodeString,
      ),
      localSsdRecoveryTimeouts: pulumi.decodeInput(
        map['localSsdRecoveryTimeouts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceTemplateSchedulingLocalSsdRecoveryTimeout.fromMap,
        ),
      ),
      maintenanceInterval: pulumi.decodeInput(
        map['maintenanceInterval'],
        pulumi.decodeString,
      ),
      maxRunDurations: pulumi.decodeInput(
        map['maxRunDurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceTemplateSchedulingMaxRunDuration.fromMap,
        ),
      ),
      minNodeCpus: pulumi.decodeInput(map['minNodeCpus'], pulumi.decodeInt),
      nodeAffinities: pulumi.decodeInput(
        map['nodeAffinities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceTemplateSchedulingNodeAffinity.fromMap,
        ),
      ),
      onHostMaintenance: pulumi.decodeInput(
        map['onHostMaintenance'],
        pulumi.decodeString,
      ),
      onInstanceStopActions: pulumi.decodeInput(
        map['onInstanceStopActions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceTemplateSchedulingOnInstanceStopAction.fromMap,
        ),
      ),
      preemptible: pulumi.decodeInput(map['preemptible'], pulumi.decodeBool),
      preemptionNoticeDurations: pulumi.decodeInput(
        map['preemptionNoticeDurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceTemplateSchedulingPreemptionNoticeDuration.fromMap,
        ),
      ),
      provisioningModel: pulumi.decodeInput(
        map['provisioningModel'],
        pulumi.decodeString,
      ),
      skipGuestOsShutdown: pulumi.decodeInput(
        map['skipGuestOsShutdown'],
        pulumi.decodeBool,
      ),
      terminationTime: pulumi.decodeInput(
        map['terminationTime'],
        pulumi.decodeString,
      ),
    );
  }
}
