// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitoring_schedule_monitoring_schedule_config_monitoring_job_definition_baseline.dart';
import 'monitoring_schedule_monitoring_schedule_config_monitoring_job_definition_monitoring_app_specification.dart';
import 'monitoring_schedule_monitoring_schedule_config_monitoring_job_definition_monitoring_inputs.dart';
import 'monitoring_schedule_monitoring_schedule_config_monitoring_job_definition_monitoring_output_config.dart';
import 'monitoring_schedule_monitoring_schedule_config_monitoring_job_definition_monitoring_resources.dart';
import 'monitoring_schedule_monitoring_schedule_config_monitoring_job_definition_network_config.dart';
import 'monitoring_schedule_monitoring_schedule_config_monitoring_job_definition_stopping_condition.dart';

class const MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinition({
  /// Baseline configuration used to validate that the data conforms to the specified constraints and statistics. Fields are documented below.
  final pulumi.Input<
    MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionBaseline?
  >?
  baseline,

  /// Map of environment variables in the Docker container.
  final pulumi.Input<Map<String, String>?>? environment,

  /// Configures the monitoring job to run a specified Docker container image. Fields are documented below.
  required final pulumi.Input<
    MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringAppSpecification
  >
  monitoringAppSpecification,

  /// Inputs for the monitoring job. Fields are documented below.
  required final pulumi.Input<
    MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringInputs
  >
  monitoringInputs,

  /// Outputs from the monitoring job to be uploaded to Amazon S3. Fields are documented below.
  required final pulumi.Input<
    MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringOutputConfig
  >
  monitoringOutputConfig,

  /// Identifies the resources, ML compute instances, and ML storage volumes to deploy for a monitoring job. Fields are documented below.
  required final pulumi.Input<
    MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringResources
  >
  monitoringResources,

  /// Networking options for the monitoring job. Fields are documented below.
  final pulumi.Input<
    MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionNetworkConfig?
  >?
  networkConfig,

  /// ARN of an IAM role that Amazon SageMaker AI can assume to perform tasks on your behalf.
  required final pulumi.Input<String> roleArn,

  /// How long the monitoring job is allowed to run. Fields are documented below.
  final pulumi.Input<
    List<
      MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionStoppingCondition
    >?
  >?
  stoppingConditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseline':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionBaseline,
            Map<String, dynamic>
          >(baseline, (value) => value.toMap()),
      'environment': ?environment,
      'monitoringAppSpecification':
          pulumi.Input.mapInputValue<
            MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringAppSpecification,
            Map<String, dynamic>
          >(monitoringAppSpecification, (value) => value.toMap()),
      'monitoringInputs':
          pulumi.Input.mapInputValue<
            MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringInputs,
            Map<String, dynamic>
          >(monitoringInputs, (value) => value.toMap()),
      'monitoringOutputConfig':
          pulumi.Input.mapInputValue<
            MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringOutputConfig,
            Map<String, dynamic>
          >(monitoringOutputConfig, (value) => value.toMap()),
      'monitoringResources':
          pulumi.Input.mapInputValue<
            MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringResources,
            Map<String, dynamic>
          >(monitoringResources, (value) => value.toMap()),
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionNetworkConfig,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'roleArn': roleArn,
      'stoppingConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionStoppingCondition
            >,
            List<Map<String, dynamic>>
          >(
            stoppingConditions,
            (value) =>
                pulumi.Input.encodeList<
                  MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionStoppingCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseline: pulumi.decodeOptionalObjectInput(
        map['baseline'],
        MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionBaseline
            .fromMap,
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      monitoringAppSpecification: pulumi.decodeObjectInput(
        map['monitoringAppSpecification'],
        MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringAppSpecification
            .fromMap,
      ),
      monitoringInputs: pulumi.decodeObjectInput(
        map['monitoringInputs'],
        MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringInputs
            .fromMap,
      ),
      monitoringOutputConfig: pulumi.decodeObjectInput(
        map['monitoringOutputConfig'],
        MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringOutputConfig
            .fromMap,
      ),
      monitoringResources: pulumi.decodeObjectInput(
        map['monitoringResources'],
        MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringResources
            .fromMap,
      ),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionNetworkConfig
            .fromMap,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      stoppingConditions: pulumi.decodeOptionalInput(
        map['stoppingConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionStoppingCondition
              .fromMap,
        ),
      ),
    );
  }
}
