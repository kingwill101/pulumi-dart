// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitor_notification_settings.dart';
import 'monitor_serverless_spark_compute.dart';
import 'monitoring_target.dart';

class const MonitorDefinition({
  /// The monitor's notification settings.
  final pulumi.Input<MonitorNotificationSettings?>? alertNotificationSettings,

  /// [Required] The ARM resource ID of the compute resource to run the monitoring job on.
  required final pulumi.Input<MonitorServerlessSparkCompute>
  computeConfiguration,

  /// The entities targeted by the monitor.
  final pulumi.Input<MonitoringTarget?>? monitoringTarget,

  /// [Required] The signals to monitor.
  required final pulumi.Input<Map<String, dynamic>> signals,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertNotificationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            MonitorNotificationSettings,
            Map<String, dynamic>
          >(alertNotificationSettings, (value) => value.toMap()),
      'computeConfiguration':
          pulumi.Input.mapInputValue<
            MonitorServerlessSparkCompute,
            Map<String, dynamic>
          >(computeConfiguration, (value) => value.toMap()),
      'monitoringTarget':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringTarget,
            Map<String, dynamic>
          >(monitoringTarget, (value) => value.toMap()),
      'signals': signals,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertNotificationSettings: pulumi.decodeOptionalObjectInput(
        map['alertNotificationSettings'],
        MonitorNotificationSettings.fromMap,
      ),
      computeConfiguration: pulumi.decodeObjectInput(
        map['computeConfiguration'],
        MonitorServerlessSparkCompute.fromMap,
      ),
      monitoringTarget: pulumi.decodeOptionalObjectInput(
        map['monitoringTarget'],
        MonitoringTarget.fromMap,
      ),
      signals: pulumi.decodeInput(
        map['signals'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
    );
  }
}
