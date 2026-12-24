// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_instance_template_scheduling_graceful_shutdown.dart';
import 'region_instance_template_scheduling_local_ssd_recovery_timeout.dart';
import 'region_instance_template_scheduling_max_run_duration.dart';
import 'region_instance_template_scheduling_node_affinity.dart';
import 'region_instance_template_scheduling_on_instance_stop_action.dart';
import 'region_instance_template_scheduling_preemption_notice_duration.dart';

class const RegionInstanceTemplateScheduling({
  /// Specifies whether the instance should be
  /// automatically restarted if it is terminated by Compute Engine (not
  /// terminated by a user). This defaults to true.
  final pulumi.Input<bool?>? automaticRestart,

  /// Specifies the availability domain to place the instance in. The value must be a number between 1 and the number of availability domains specified in the spread placement policy attached to the instance.
  final pulumi.Input<int?>? availabilityDomain,

  /// Beta Settings for the instance to perform a graceful shutdown. Structure is documented below.
  final pulumi.Input<RegionInstanceTemplateSchedulingGracefulShutdown?>?
  gracefulShutdown,

  /// Specifies the time in seconds for host error detection, the value must be within the range of [90, 330] with the increment of 30, if unset, the default behavior of host error recovery will be used.
  final pulumi.Input<int?>? hostErrorTimeoutSeconds,

  /// Describe the type of termination action for `SPOT` VM. Can be `STOP` or `DELETE`.  Read more on [here](https://cloud.google.com/compute/docs/instances/create-use-spot)
  final pulumi.Input<String?>? instanceTerminationAction,

  /// (../guides/provider_versions.html.markdown) Specifies the maximum amount of time a Local Ssd Vm should wait while recovery of the Local Ssd state is attempted. Its value should be in between 0 and 168 hours with hour granularity and the default value being 1 hour. Structure is documented below.
  final pulumi.Input<
    List<RegionInstanceTemplateSchedulingLocalSsdRecoveryTimeout>?
  >?
  localSsdRecoveryTimeouts,

  /// Specifies the frequency of planned maintenance events. The accepted values are: `PERIODIC`.
  final pulumi.Input<String?>? maintenanceInterval,

  /// The duration of the instance. Instance will run and be terminated after then, the termination action could be defined in `instanceTerminationAction`. Only support `DELETE` `instanceTerminationAction` at this point. Structure is documented below.
  final pulumi.Input<RegionInstanceTemplateSchedulingMaxRunDuration?>?
  maxRunDuration,

  /// Minimum number of cpus for the instance.
  final pulumi.Input<int?>? minNodeCpus,

  /// Specifies node affinities or anti-affinities
  /// to determine which sole-tenant nodes your instances and managed instance
  /// groups will use as host systems. Read more on sole-tenant node creation
  /// [here](https://cloud.google.com/compute/docs/nodes/create-nodes).
  /// Structure documented below.
  final pulumi.Input<List<RegionInstanceTemplateSchedulingNodeAffinity>?>?
  nodeAffinities,

  /// Defines the maintenance behavior for this
  /// instance.
  final pulumi.Input<String?>? onHostMaintenance,

  /// Defines the behaviour for instances with the instance_termination_action.
  final pulumi.Input<RegionInstanceTemplateSchedulingOnInstanceStopAction?>?
  onInstanceStopAction,

  /// Allows instance to be preempted. This defaults to
  /// false. Read more on this
  /// [here](https://cloud.google.com/compute/docs/instances/preemptible).
  final pulumi.Input<bool?>? preemptible,

  /// Specifies the Metadata Service preemption notice duration before the GCE ACPI G2 Soft Off signal is triggered for Spot VMs only. If not specified, there will be no wait before the G2 Soft Off signal is triggered. Structure is documented below.
  final pulumi.Input<RegionInstanceTemplateSchedulingPreemptionNoticeDuration?>?
  preemptionNoticeDuration,

  /// Describe the type of provisioning model for the instance. This field accepts the value `STANDARD`, `SPOT`, `FLEX_START`, or `RESERVATION_BOUND`. If the value is `STANDARD`, there will be no discount. If this is set to `SPOT`,
  /// `preemptible` should be `true` and `automaticRestart` should be
  /// `false`. For more info about
  /// `SPOT`, read [here](https://cloud.google.com/compute/docs/instances/spot).
  /// If this is set to `FLEX_START`, `automaticRestart` should be `false` and `instanceTerminationAction` should be set to `DELETE`. A `maxRunDuration` must also be specified. For more info about
  /// `FLEX_START`, read [here](https://cloud.google.com/compute/docs/instances/flex-start-vms).
  /// If this is set to `RESERVATION_BOUND`, the instance is bound to a specific reservation and will only consume capacity from that reservation. A `reservationAffinity` block with `type` set to `SPECIFIC_RESERVATION` should also be configured.
  final pulumi.Input<String?>? provisioningModel,

  /// Beta Boolean parameter. Default is false and there will be 120 seconds between GCE ACPI G2 Soft Off and ACPI G3 Mechanical Off for Standard VMs and 30 seconds for Spot VMs.
  final pulumi.Input<bool?>? skipGuestOsShutdown,

  /// Specifies the timestamp, when the instance will be terminated, in RFC3339 text format. If specified, the instance termination action will be performed at the termination time.
  final pulumi.Input<String?>? terminationTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticRestart': ?automaticRestart,
      'availabilityDomain': ?availabilityDomain,
      'gracefulShutdown':
          ?pulumi.Input.mapOptionalInputValue<
            RegionInstanceTemplateSchedulingGracefulShutdown,
            Map<String, dynamic>
          >(gracefulShutdown, (value) => value.toMap()),
      'hostErrorTimeoutSeconds': ?hostErrorTimeoutSeconds,
      'instanceTerminationAction': ?instanceTerminationAction,
      'localSsdRecoveryTimeouts':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionInstanceTemplateSchedulingLocalSsdRecoveryTimeout>,
            List<Map<String, dynamic>>
          >(
            localSsdRecoveryTimeouts,
            (value) =>
                pulumi.Input.encodeList<
                  RegionInstanceTemplateSchedulingLocalSsdRecoveryTimeout,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maintenanceInterval': ?maintenanceInterval,
      'maxRunDuration':
          ?pulumi.Input.mapOptionalInputValue<
            RegionInstanceTemplateSchedulingMaxRunDuration,
            Map<String, dynamic>
          >(maxRunDuration, (value) => value.toMap()),
      'minNodeCpus': ?minNodeCpus,
      'nodeAffinities':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionInstanceTemplateSchedulingNodeAffinity>,
            List<Map<String, dynamic>>
          >(
            nodeAffinities,
            (value) =>
                pulumi.Input.encodeList<
                  RegionInstanceTemplateSchedulingNodeAffinity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'onHostMaintenance': ?onHostMaintenance,
      'onInstanceStopAction':
          ?pulumi.Input.mapOptionalInputValue<
            RegionInstanceTemplateSchedulingOnInstanceStopAction,
            Map<String, dynamic>
          >(onInstanceStopAction, (value) => value.toMap()),
      'preemptible': ?preemptible,
      'preemptionNoticeDuration':
          ?pulumi.Input.mapOptionalInputValue<
            RegionInstanceTemplateSchedulingPreemptionNoticeDuration,
            Map<String, dynamic>
          >(preemptionNoticeDuration, (value) => value.toMap()),
      'provisioningModel': ?provisioningModel,
      'skipGuestOsShutdown': ?skipGuestOsShutdown,
      'terminationTime': ?terminationTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticRestart: pulumi.decodeOptionalInput(
        map['automaticRestart'],
        pulumi.decodeBool,
      ),
      availabilityDomain: pulumi.decodeOptionalInput(
        map['availabilityDomain'],
        pulumi.decodeInt,
      ),
      gracefulShutdown: pulumi.decodeOptionalObjectInput(
        map['gracefulShutdown'],
        RegionInstanceTemplateSchedulingGracefulShutdown.fromMap,
      ),
      hostErrorTimeoutSeconds: pulumi.decodeOptionalInput(
        map['hostErrorTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      instanceTerminationAction: pulumi.decodeOptionalInput(
        map['instanceTerminationAction'],
        pulumi.decodeString,
      ),
      localSsdRecoveryTimeouts: pulumi.decodeOptionalInput(
        map['localSsdRecoveryTimeouts'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionInstanceTemplateSchedulingLocalSsdRecoveryTimeout.fromMap,
        ),
      ),
      maintenanceInterval: pulumi.decodeOptionalInput(
        map['maintenanceInterval'],
        pulumi.decodeString,
      ),
      maxRunDuration: pulumi.decodeOptionalObjectInput(
        map['maxRunDuration'],
        RegionInstanceTemplateSchedulingMaxRunDuration.fromMap,
      ),
      minNodeCpus: pulumi.decodeOptionalInput(
        map['minNodeCpus'],
        pulumi.decodeInt,
      ),
      nodeAffinities: pulumi.decodeOptionalInput(
        map['nodeAffinities'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionInstanceTemplateSchedulingNodeAffinity.fromMap,
        ),
      ),
      onHostMaintenance: pulumi.decodeOptionalInput(
        map['onHostMaintenance'],
        pulumi.decodeString,
      ),
      onInstanceStopAction: pulumi.decodeOptionalObjectInput(
        map['onInstanceStopAction'],
        RegionInstanceTemplateSchedulingOnInstanceStopAction.fromMap,
      ),
      preemptible: pulumi.decodeOptionalInput(
        map['preemptible'],
        pulumi.decodeBool,
      ),
      preemptionNoticeDuration: pulumi.decodeOptionalObjectInput(
        map['preemptionNoticeDuration'],
        RegionInstanceTemplateSchedulingPreemptionNoticeDuration.fromMap,
      ),
      provisioningModel: pulumi.decodeOptionalInput(
        map['provisioningModel'],
        pulumi.decodeString,
      ),
      skipGuestOsShutdown: pulumi.decodeOptionalInput(
        map['skipGuestOsShutdown'],
        pulumi.decodeBool,
      ),
      terminationTime: pulumi.decodeOptionalInput(
        map['terminationTime'],
        pulumi.decodeString,
      ),
    );
  }
}
