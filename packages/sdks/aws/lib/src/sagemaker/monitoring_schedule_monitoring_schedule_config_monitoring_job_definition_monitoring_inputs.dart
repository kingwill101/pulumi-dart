// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitoring_schedule_monitoring_schedule_config_monitoring_job_definition_monitoring_inputs_batch_transform_input.dart';
import 'monitoring_schedule_monitoring_schedule_config_monitoring_job_definition_monitoring_inputs_endpoint_input.dart';

class const MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringInputs({
  /// Input object for the batch transform job. Fields are documented below.
  final pulumi.Input<
    MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringInputsBatchTransformInput?
  >?
  batchTransformInput,

  /// Endpoint for a monitoring job. Fields are documented below.
  final pulumi.Input<
    MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringInputsEndpointInput?
  >?
  endpointInput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchTransformInput':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringInputsBatchTransformInput,
            Map<String, dynamic>
          >(batchTransformInput, (value) => value.toMap()),
      'endpointInput':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringInputsEndpointInput,
            Map<String, dynamic>
          >(endpointInput, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchTransformInput: pulumi.decodeOptionalObjectInput(
        map['batchTransformInput'],
        MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringInputsBatchTransformInput
            .fromMap,
      ),
      endpointInput: pulumi.decodeOptionalObjectInput(
        map['endpointInput'],
        MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringInputsEndpointInput
            .fromMap,
      ),
    );
  }
}
