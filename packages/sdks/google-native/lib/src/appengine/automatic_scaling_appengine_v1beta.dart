// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cpu_utilization_appengine_v1beta.dart';
import 'custom_metric.dart';
import 'disk_utilization_appengine_v1beta.dart';
import 'network_utilization_appengine_v1beta.dart';
import 'request_utilization_appengine_v1beta.dart';
import 'standard_scheduler_settings_appengine_v1beta.dart';

/// Automatic scaling is based on request rate, response latencies, and other application metrics.
class const AutomaticScalingAppengineV1beta({
  /// The time period that the Autoscaler (https://cloud.google.com/compute/docs/autoscaler/) should wait before it starts collecting information from a new instance. This prevents the autoscaler from collecting information when the instance is initializing, during which the collected usage would not be reliable. Only applicable in the App Engine flexible environment.
  final pulumi.Input<String?>? coolDownPeriod,

  /// Target scaling by CPU usage.
  final pulumi.Input<CpuUtilizationAppengineV1beta?>? cpuUtilization,

  /// Target scaling by user-provided metrics. Only applicable in the App Engine flexible environment.
  final pulumi.Input<List<CustomMetric>?>? customMetrics,

  /// Target scaling by disk usage.
  final pulumi.Input<DiskUtilizationAppengineV1beta?>? diskUtilization,

  /// Number of concurrent requests an automatic scaling instance can accept before the scheduler spawns a new instance.Defaults to a runtime-specific value.
  final pulumi.Input<int?>? maxConcurrentRequests,

  /// Maximum number of idle instances that should be maintained for this version.
  final pulumi.Input<int?>? maxIdleInstances,

  /// Maximum amount of time that a request should wait in the pending queue before starting a new instance to handle it.
  final pulumi.Input<String?>? maxPendingLatency,

  /// Maximum number of instances that should be started to handle requests for this version.
  final pulumi.Input<int?>? maxTotalInstances,

  /// Minimum number of idle instances that should be maintained for this version. Only applicable for the default version of a service.
  final pulumi.Input<int?>? minIdleInstances,

  /// Minimum amount of time a request should wait in the pending queue before starting a new instance to handle it.
  final pulumi.Input<String?>? minPendingLatency,

  /// Minimum number of running instances that should be maintained for this version.
  final pulumi.Input<int?>? minTotalInstances,

  /// Target scaling by network usage.
  final pulumi.Input<NetworkUtilizationAppengineV1beta?>? networkUtilization,

  /// Target scaling by request utilization.
  final pulumi.Input<RequestUtilizationAppengineV1beta?>? requestUtilization,

  /// Scheduler settings for standard environment.
  final pulumi.Input<StandardSchedulerSettingsAppengineV1beta?>?
  standardSchedulerSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coolDownPeriod': ?coolDownPeriod,
      'cpuUtilization':
          ?pulumi.Input.mapOptionalInputValue<
            CpuUtilizationAppengineV1beta,
            Map<String, dynamic>
          >(cpuUtilization, (value) => value.toMap()),
      'customMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomMetric>,
            List<Map<String, dynamic>>
          >(
            customMetrics,
            (value) =>
                pulumi.Input.encodeList<CustomMetric, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'diskUtilization':
          ?pulumi.Input.mapOptionalInputValue<
            DiskUtilizationAppengineV1beta,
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
            NetworkUtilizationAppengineV1beta,
            Map<String, dynamic>
          >(networkUtilization, (value) => value.toMap()),
      'requestUtilization':
          ?pulumi.Input.mapOptionalInputValue<
            RequestUtilizationAppengineV1beta,
            Map<String, dynamic>
          >(requestUtilization, (value) => value.toMap()),
      'standardSchedulerSettings':
          ?pulumi.Input.mapOptionalInputValue<
            StandardSchedulerSettingsAppengineV1beta,
            Map<String, dynamic>
          >(standardSchedulerSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coolDownPeriod: pulumi.decodeOptionalInput(
        map['coolDownPeriod'],
        pulumi.decodeString,
      ),
      cpuUtilization: pulumi.decodeOptionalObjectInput(
        map['cpuUtilization'],
        CpuUtilizationAppengineV1beta.fromMap,
      ),
      customMetrics: pulumi.decodeOptionalInput(
        map['customMetrics'],
        (value) => pulumi.decodeObjectList(value, CustomMetric.fromMap),
      ),
      diskUtilization: pulumi.decodeOptionalObjectInput(
        map['diskUtilization'],
        DiskUtilizationAppengineV1beta.fromMap,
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
        NetworkUtilizationAppengineV1beta.fromMap,
      ),
      requestUtilization: pulumi.decodeOptionalObjectInput(
        map['requestUtilization'],
        RequestUtilizationAppengineV1beta.fromMap,
      ),
      standardSchedulerSettings: pulumi.decodeOptionalObjectInput(
        map['standardSchedulerSettings'],
        StandardSchedulerSettingsAppengineV1beta.fromMap,
      ),
    );
  }
}
