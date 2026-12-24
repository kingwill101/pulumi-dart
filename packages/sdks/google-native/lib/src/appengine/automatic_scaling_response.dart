// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cpu_utilization_response.dart';
import 'disk_utilization_response.dart';
import 'network_utilization_response.dart';
import 'request_utilization_response.dart';
import 'standard_scheduler_settings_response.dart';

/// Automatic scaling is based on request rate, response latencies, and other application metrics.
class const AutomaticScalingResponse({
  /// The time period that the Autoscaler (https://cloud.google.com/compute/docs/autoscaler/) should wait before it starts collecting information from a new instance. This prevents the autoscaler from collecting information when the instance is initializing, during which the collected usage would not be reliable. Only applicable in the App Engine flexible environment.
  required final pulumi.Input<String> coolDownPeriod,

  /// Target scaling by CPU usage.
  required final pulumi.Input<CpuUtilizationResponse> cpuUtilization,

  /// Target scaling by disk usage.
  required final pulumi.Input<DiskUtilizationResponse> diskUtilization,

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
  required final pulumi.Input<NetworkUtilizationResponse> networkUtilization,

  /// Target scaling by request utilization.
  required final pulumi.Input<RequestUtilizationResponse> requestUtilization,

  /// Scheduler settings for standard environment.
  required final pulumi.Input<StandardSchedulerSettingsResponse>
  standardSchedulerSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coolDownPeriod': coolDownPeriod,
      'cpuUtilization':
          pulumi.Input.mapInputValue<
            CpuUtilizationResponse,
            Map<String, dynamic>
          >(cpuUtilization, (value) => value.toMap()),
      'diskUtilization':
          pulumi.Input.mapInputValue<
            DiskUtilizationResponse,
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
            NetworkUtilizationResponse,
            Map<String, dynamic>
          >(networkUtilization, (value) => value.toMap()),
      'requestUtilization':
          pulumi.Input.mapInputValue<
            RequestUtilizationResponse,
            Map<String, dynamic>
          >(requestUtilization, (value) => value.toMap()),
      'standardSchedulerSettings':
          pulumi.Input.mapInputValue<
            StandardSchedulerSettingsResponse,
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
        CpuUtilizationResponse.fromMap,
      ),
      diskUtilization: pulumi.decodeObjectInput(
        map['diskUtilization'],
        DiskUtilizationResponse.fromMap,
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
        NetworkUtilizationResponse.fromMap,
      ),
      requestUtilization: pulumi.decodeObjectInput(
        map['requestUtilization'],
        RequestUtilizationResponse.fromMap,
      ),
      standardSchedulerSettings: pulumi.decodeObjectInput(
        map['standardSchedulerSettings'],
        StandardSchedulerSettingsResponse.fromMap,
      ),
    );
  }
}
