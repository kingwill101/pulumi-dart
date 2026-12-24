// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flexible_app_version_automatic_scaling_cpu_utilization.dart';
import 'flexible_app_version_automatic_scaling_disk_utilization.dart';
import 'flexible_app_version_automatic_scaling_network_utilization.dart';
import 'flexible_app_version_automatic_scaling_request_utilization.dart';

class const FlexibleAppVersionAutomaticScaling({
  /// The time period that the Autoscaler should wait before it starts collecting information from a new instance.
  /// This prevents the autoscaler from collecting information when the instance is initializing,
  /// during which the collected usage would not be reliable. Default: 120s
  final pulumi.Input<String?>? coolDownPeriod,

  /// Target scaling by CPU usage.
  /// Structure is documented below.
  required final pulumi.Input<FlexibleAppVersionAutomaticScalingCpuUtilization>
  cpuUtilization,

  /// Target scaling by disk usage.
  /// Structure is documented below.
  final pulumi.Input<FlexibleAppVersionAutomaticScalingDiskUtilization?>?
  diskUtilization,

  /// Number of concurrent requests an automatic scaling instance can accept before the scheduler spawns a new instance.
  /// Defaults to a runtime-specific value.
  final pulumi.Input<int?>? maxConcurrentRequests,

  /// Maximum number of idle instances that should be maintained for this version.
  final pulumi.Input<int?>? maxIdleInstances,

  /// Maximum amount of time that a request should wait in the pending queue before starting a new instance to handle it.
  final pulumi.Input<String?>? maxPendingLatency,

  /// Maximum number of instances that should be started to handle requests for this version. Default: 20
  final pulumi.Input<int?>? maxTotalInstances,

  /// Minimum number of idle instances that should be maintained for this version. Only applicable for the default version of a service.
  final pulumi.Input<int?>? minIdleInstances,

  /// Minimum amount of time a request should wait in the pending queue before starting a new instance to handle it.
  final pulumi.Input<String?>? minPendingLatency,

  /// Minimum number of running instances that should be maintained for this version. Default: 2
  final pulumi.Input<int?>? minTotalInstances,

  /// Target scaling by network usage.
  /// Structure is documented below.
  final pulumi.Input<FlexibleAppVersionAutomaticScalingNetworkUtilization?>?
  networkUtilization,

  /// Target scaling by request utilization.
  /// Structure is documented below.
  final pulumi.Input<FlexibleAppVersionAutomaticScalingRequestUtilization?>?
  requestUtilization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coolDownPeriod': ?coolDownPeriod,
      'cpuUtilization':
          pulumi.Input.mapInputValue<
            FlexibleAppVersionAutomaticScalingCpuUtilization,
            Map<String, dynamic>
          >(cpuUtilization, (value) => value.toMap()),
      'diskUtilization':
          ?pulumi.Input.mapOptionalInputValue<
            FlexibleAppVersionAutomaticScalingDiskUtilization,
            Map<String, dynamic>
          >(diskUtilization, (value) => value.toMap()),
      'maxConcurrentRequests': ?maxConcurrentRequests,
      'maxIdleInstances': ?maxIdleInstances,
      'maxPendingLatency': ?maxPendingLatency,
      'maxTotalInstances': ?maxTotalInstances,
      'minIdleInstances': ?minIdleInstances,
      'minPendingLatency': ?minPendingLatency,
      'minTotalInstances': ?minTotalInstances,
      'networkUtilization':
          ?pulumi.Input.mapOptionalInputValue<
            FlexibleAppVersionAutomaticScalingNetworkUtilization,
            Map<String, dynamic>
          >(networkUtilization, (value) => value.toMap()),
      'requestUtilization':
          ?pulumi.Input.mapOptionalInputValue<
            FlexibleAppVersionAutomaticScalingRequestUtilization,
            Map<String, dynamic>
          >(requestUtilization, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coolDownPeriod: pulumi.decodeOptionalInput(
        map['coolDownPeriod'],
        pulumi.decodeString,
      ),
      cpuUtilization: pulumi.decodeObjectInput(
        map['cpuUtilization'],
        FlexibleAppVersionAutomaticScalingCpuUtilization.fromMap,
      ),
      diskUtilization: pulumi.decodeOptionalObjectInput(
        map['diskUtilization'],
        FlexibleAppVersionAutomaticScalingDiskUtilization.fromMap,
      ),
      maxConcurrentRequests: pulumi.decodeOptionalInput(
        map['maxConcurrentRequests'],
        pulumi.decodeInt,
      ),
      maxIdleInstances: pulumi.decodeOptionalInput(
        map['maxIdleInstances'],
        pulumi.decodeInt,
      ),
      maxPendingLatency: pulumi.decodeOptionalInput(
        map['maxPendingLatency'],
        pulumi.decodeString,
      ),
      maxTotalInstances: pulumi.decodeOptionalInput(
        map['maxTotalInstances'],
        pulumi.decodeInt,
      ),
      minIdleInstances: pulumi.decodeOptionalInput(
        map['minIdleInstances'],
        pulumi.decodeInt,
      ),
      minPendingLatency: pulumi.decodeOptionalInput(
        map['minPendingLatency'],
        pulumi.decodeString,
      ),
      minTotalInstances: pulumi.decodeOptionalInput(
        map['minTotalInstances'],
        pulumi.decodeInt,
      ),
      networkUtilization: pulumi.decodeOptionalObjectInput(
        map['networkUtilization'],
        FlexibleAppVersionAutomaticScalingNetworkUtilization.fromMap,
      ),
      requestUtilization: pulumi.decodeOptionalObjectInput(
        map['requestUtilization'],
        FlexibleAppVersionAutomaticScalingRequestUtilization.fromMap,
      ),
    );
  }
}
