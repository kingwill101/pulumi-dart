// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitoring_schedule_monitoring_schedule_config_monitoring_job_definition_baseline_constraints_resource.dart';
import 'monitoring_schedule_monitoring_schedule_config_monitoring_job_definition_baseline_statistics_resource.dart';

class const MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionBaseline({
  final pulumi.Input<String?>? baseliningJobName,
  final pulumi.Input<
    MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionBaselineConstraintsResource?
  >?
  constraintsResource,
  final pulumi.Input<
    MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionBaselineStatisticsResource?
  >?
  statisticsResource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseliningJobName': ?baseliningJobName,
      'constraintsResource':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionBaselineConstraintsResource,
            Map<String, dynamic>
          >(constraintsResource, (value) => value.toMap()),
      'statisticsResource':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionBaselineStatisticsResource,
            Map<String, dynamic>
          >(statisticsResource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseliningJobName: pulumi.decodeOptionalInput(
        map['baseliningJobName'],
        pulumi.decodeString,
      ),
      constraintsResource: pulumi.decodeOptionalObjectInput(
        map['constraintsResource'],
        MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionBaselineConstraintsResource
            .fromMap,
      ),
      statisticsResource: pulumi.decodeOptionalObjectInput(
        map['statisticsResource'],
        MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionBaselineStatisticsResource
            .fromMap,
      ),
    );
  }
}
