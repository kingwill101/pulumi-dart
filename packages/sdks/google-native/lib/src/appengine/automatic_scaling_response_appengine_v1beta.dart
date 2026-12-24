// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cpu_utilization_response_appengine_v1beta.dart';
import 'custom_metric_response.dart';
import 'disk_utilization_response_appengine_v1beta.dart';
import 'network_utilization_response_appengine_v1beta.dart';
import 'request_utilization_response_appengine_v1beta.dart';
import 'standard_scheduler_settings_response_appengine_v1beta.dart';

/// Automatic scaling is based on request rate, response latencies, and other application metrics.
class const AutomaticScalingResponseAppengineV1beta({
  /// The time period that the Autoscaler (https://cloud.google.com/compute/docs/autoscaler/) should wait before it starts collecting information from a new instance. This prevents the autoscaler from collecting information when the instance is initializing, during which the collected usage would not be reliable. Only applicable in the App Engine flexible environment.
  required final pulumi.Input<String> coolDownPeriod,

  /// Target scaling by CPU usage.
  required final pulumi.Input<CpuUtilizationResponseAppengineV1beta>
  cpuUtilization,

  /// Target scaling by user-provided metrics. Only applicable in the App Engine flexible environment.
  required final pulumi.Input<List<CustomMetricResponse>> customMetrics,

  /// Target scaling by disk usage.
  required final pulumi.Input<DiskUtilizationResponseAppengineV1beta>
  diskUtilization,

  /// Number of concurrent requests an automatic scaling instance can accept before the scheduler spawns a new instance.Defaults to a runtime-specific value.
  required final pulumi.Input<int> maxConcurrentRequests,

  /// Maximum number of idle instances that should be maintained for this version.
  required final pulumi.Input<int> maxIdleInstances,

  /// Maximum amount of time that a request should wait in the pending queue before starting a new instance to handle it.
  required final pulumi.Input<String> maxPendingLatency,

  /// Maximum number of instances that should be started to handle requests for this version.
  required final pulumi.Input<int> maxTotalInstances,

  /// Minimum number of idle instances that should be maintained for this version. Only applicable for the default version of a service.
  required final pulumi.Input<int> minIdleInstances,

  /// Minimum amount of time a request should wait in the pending queue before starting a new instance to handle it.
  required final pulumi.Input<String> minPendingLatency,

  /// Minimum number of running instances that should be maintained for this version.
  required final pulumi.Input<int> minTotalInstances,

  /// Target scaling by network usage.
  required final pulumi.Input<NetworkUtilizationResponseAppengineV1beta>
  networkUtilization,

  /// Target scaling by request utilization.
  required final pulumi.Input<RequestUtilizationResponseAppengineV1beta>
  requestUtilization,

  /// Scheduler settings for standard environment.
  required final pulumi.Input<StandardSchedulerSettingsResponseAppengineV1beta>
  standardSchedulerSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coolDownPeriod': coolDownPeriod,
      'cpuUtilization':
          pulumi.Input.mapInputValue<
            CpuUtilizationResponseAppengineV1beta,
            Map<String, dynamic>
          >(cpuUtilization, (value) => value.toMap()),
      'customMetrics':
          pulumi.Input.mapInputValue<
            List<CustomMetricResponse>,
            List<Map<String, dynamic>>
          >(
            customMetrics,
            (value) =>
                pulumi.Input.encodeList<
                  CustomMetricResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'diskUtilization':
          pulumi.Input.mapInputValue<
            DiskUtilizationResponseAppengineV1beta,
            Map<String, dynamic>
          >(diskUtilization, (value) => value.toMap()),
      'maxConcurrentRequests': maxConcurrentRequests,
      'maxIdleInstances': maxIdleInstances,
      'maxPendingLatency': maxPendingLatency,
      'maxTotalInstances': maxTotalInstances,
      'minIdleInstances': minIdleInstances,
      'minPendingLatency': minPendingLatency,
      'minTotalInstances': minTotalInstances,
      'networkUtilization':
          pulumi.Input.mapInputValue<
            NetworkUtilizationResponseAppengineV1beta,
            Map<String, dynamic>
          >(networkUtilization, (value) => value.toMap()),
      'requestUtilization':
          pulumi.Input.mapInputValue<
            RequestUtilizationResponseAppengineV1beta,
            Map<String, dynamic>
          >(requestUtilization, (value) => value.toMap()),
      'standardSchedulerSettings':
          pulumi.Input.mapInputValue<
            StandardSchedulerSettingsResponseAppengineV1beta,
            Map<String, dynamic>
          >(standardSchedulerSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coolDownPeriod: pulumi.decodeInput(
        map['coolDownPeriod'],
        pulumi.decodeString,
      ),
      cpuUtilization: pulumi.decodeObjectInput(
        map['cpuUtilization'],
        CpuUtilizationResponseAppengineV1beta.fromMap,
      ),
      customMetrics: pulumi.decodeInput(
        map['customMetrics'],
        (value) => pulumi.decodeObjectList(value, CustomMetricResponse.fromMap),
      ),
      diskUtilization: pulumi.decodeObjectInput(
        map['diskUtilization'],
        DiskUtilizationResponseAppengineV1beta.fromMap,
      ),
      maxConcurrentRequests: pulumi.decodeInput(
        map['maxConcurrentRequests'],
        pulumi.decodeInt,
      ),
      maxIdleInstances: pulumi.decodeInput(
        map['maxIdleInstances'],
        pulumi.decodeInt,
      ),
      maxPendingLatency: pulumi.decodeInput(
        map['maxPendingLatency'],
        pulumi.decodeString,
      ),
      maxTotalInstances: pulumi.decodeInput(
        map['maxTotalInstances'],
        pulumi.decodeInt,
      ),
      minIdleInstances: pulumi.decodeInput(
        map['minIdleInstances'],
        pulumi.decodeInt,
      ),
      minPendingLatency: pulumi.decodeInput(
        map['minPendingLatency'],
        pulumi.decodeString,
      ),
      minTotalInstances: pulumi.decodeInput(
        map['minTotalInstances'],
        pulumi.decodeInt,
      ),
      networkUtilization: pulumi.decodeObjectInput(
        map['networkUtilization'],
        NetworkUtilizationResponseAppengineV1beta.fromMap,
      ),
      requestUtilization: pulumi.decodeObjectInput(
        map['requestUtilization'],
        RequestUtilizationResponseAppengineV1beta.fromMap,
      ),
      standardSchedulerSettings: pulumi.decodeObjectInput(
        map['standardSchedulerSettings'],
        StandardSchedulerSettingsResponseAppengineV1beta.fromMap,
      ),
    );
  }
}
