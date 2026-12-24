// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitoring_schedule_monitoring_schedule_config_monitoring_job_definition.dart';
import 'monitoring_schedule_monitoring_schedule_config_schedule_config.dart';

class const MonitoringScheduleMonitoringScheduleConfig({
  /// Defines the monitoring job. Fields are documented below.
  final pulumi.Input<
    MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinition?
  >?
  monitoringJobDefinition,

  /// The name of the monitoring job definition to schedule.
  final pulumi.Input<String?>? monitoringJobDefinitionName,

  /// The type of the monitoring job definition to schedule. Valid values are `DataQuality`, `ModelQuality`, `ModelBias` or `ModelExplainability`
  required final pulumi.Input<String> monitoringType,

  /// Configures the monitoring schedule. Fields are documented below.
  final pulumi.Input<MonitoringScheduleMonitoringScheduleConfigScheduleConfig?>?
  scheduleConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monitoringJobDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinition,
            Map<String, dynamic>
          >(monitoringJobDefinition, (value) => value.toMap()),
      'monitoringJobDefinitionName': ?monitoringJobDefinitionName,
      'monitoringType': monitoringType,
      'scheduleConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringScheduleMonitoringScheduleConfigScheduleConfig,
            Map<String, dynamic>
          >(scheduleConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monitoringJobDefinition: pulumi.decodeOptionalObjectInput(
        map['monitoringJobDefinition'],
        MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinition
            .fromMap,
      ),
      monitoringJobDefinitionName: pulumi.decodeOptionalInput(
        map['monitoringJobDefinitionName'],
        pulumi.decodeString,
      ),
      monitoringType: pulumi.decodeInput(
        map['monitoringType'],
        pulumi.decodeString,
      ),
      scheduleConfig: pulumi.decodeOptionalObjectInput(
        map['scheduleConfig'],
        MonitoringScheduleMonitoringScheduleConfigScheduleConfig.fromMap,
      ),
    );
  }
}
