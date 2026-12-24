// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_application_configuration_flink_application_configuration_checkpoint_configuration.dart';
import 'application_application_configuration_flink_application_configuration_monitoring_configuration.dart';
import 'application_application_configuration_flink_application_configuration_parallelism_configuration.dart';

class const ApplicationApplicationConfigurationFlinkApplicationConfiguration({
  /// Application's checkpointing configuration. See `checkpointConfiguration` Block below.
  final pulumi.Input<
    ApplicationApplicationConfigurationFlinkApplicationConfigurationCheckpointConfiguration?
  >?
  checkpointConfiguration,

  /// Configuration parameters for CloudWatch logging for an application. See `monitoringConfiguration` Block below.
  final pulumi.Input<
    ApplicationApplicationConfigurationFlinkApplicationConfigurationMonitoringConfiguration?
  >?
  monitoringConfiguration,

  /// Parameters for how an application executes multiple tasks simultaneously. See `parallelismConfiguration` Block below.
  final pulumi.Input<
    ApplicationApplicationConfigurationFlinkApplicationConfigurationParallelismConfiguration?
  >?
  parallelismConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkpointConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfigurationFlinkApplicationConfigurationCheckpointConfiguration,
            Map<String, dynamic>
          >(checkpointConfiguration, (value) => value.toMap()),
      'monitoringConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfigurationFlinkApplicationConfigurationMonitoringConfiguration,
            Map<String, dynamic>
          >(monitoringConfiguration, (value) => value.toMap()),
      'parallelismConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfigurationFlinkApplicationConfigurationParallelismConfiguration,
            Map<String, dynamic>
          >(parallelismConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkpointConfiguration: pulumi.decodeOptionalObjectInput(
        map['checkpointConfiguration'],
        ApplicationApplicationConfigurationFlinkApplicationConfigurationCheckpointConfiguration
            .fromMap,
      ),
      monitoringConfiguration: pulumi.decodeOptionalObjectInput(
        map['monitoringConfiguration'],
        ApplicationApplicationConfigurationFlinkApplicationConfigurationMonitoringConfiguration
            .fromMap,
      ),
      parallelismConfiguration: pulumi.decodeOptionalObjectInput(
        map['parallelismConfiguration'],
        ApplicationApplicationConfigurationFlinkApplicationConfigurationParallelismConfiguration
            .fromMap,
      ),
    );
  }
}
