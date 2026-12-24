// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitor_notification_settings_response.dart';
import 'monitor_serverless_spark_compute_response.dart';
import 'monitoring_target_response.dart';

class const MonitorDefinitionResponse({
  /// The monitor's notification settings.
  final pulumi.Input<MonitorNotificationSettingsResponse?>?
  alertNotificationSettings,

  /// [Required] The ARM resource ID of the compute resource to run the monitoring job on.
  required final pulumi.Input<MonitorServerlessSparkComputeResponse>
  computeConfiguration,

  /// The entities targeted by the monitor.
  final pulumi.Input<MonitoringTargetResponse?>? monitoringTarget,

  /// [Required] The signals to monitor.
  required final pulumi.Input<Map<String, dynamic>> signals,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertNotificationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            MonitorNotificationSettingsResponse,
            Map<String, dynamic>
          >(alertNotificationSettings, (value) => value.toMap()),
      'computeConfiguration':
          pulumi.Input.mapInputValue<
            MonitorServerlessSparkComputeResponse,
            Map<String, dynamic>
          >(computeConfiguration, (value) => value.toMap()),
      'monitoringTarget':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringTargetResponse,
            Map<String, dynamic>
          >(monitoringTarget, (value) => value.toMap()),
      'signals': signals,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertNotificationSettings: pulumi.decodeOptionalObjectInput(
        map['alertNotificationSettings'],
        MonitorNotificationSettingsResponse.fromMap,
      ),
      computeConfiguration: pulumi.decodeObjectInput(
        map['computeConfiguration'],
        MonitorServerlessSparkComputeResponse.fromMap,
      ),
      monitoringTarget: pulumi.decodeOptionalObjectInput(
        map['monitoringTarget'],
        MonitoringTargetResponse.fromMap,
      ),
      signals: pulumi.decodeInput(
        map['signals'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
    );
  }
}
