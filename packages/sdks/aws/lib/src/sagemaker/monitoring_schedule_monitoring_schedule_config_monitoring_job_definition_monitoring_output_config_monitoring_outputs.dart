// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitoring_schedule_monitoring_schedule_config_monitoring_job_definition_monitoring_output_config_monitoring_outputs_s3_output.dart';

class const MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringOutputConfigMonitoringOutputs({
  /// Amazon S3 storage location where the results of a monitoring job are saved. Fields are documented below.
  required final pulumi.Input<
    MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringOutputConfigMonitoringOutputsS3Output
  >
  s3Output,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Output':
          pulumi.Input.mapInputValue<
            MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringOutputConfigMonitoringOutputsS3Output,
            Map<String, dynamic>
          >(s3Output, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Output: pulumi.decodeObjectInput(
        map['s3Output'],
        MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringOutputConfigMonitoringOutputsS3Output
            .fromMap,
      ),
    );
  }
}
