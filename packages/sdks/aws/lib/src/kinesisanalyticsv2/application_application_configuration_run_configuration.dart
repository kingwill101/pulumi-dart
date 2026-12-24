// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_application_configuration_run_configuration_application_restore_configuration.dart';
import 'application_application_configuration_run_configuration_flink_run_configuration.dart';

class const ApplicationApplicationConfigurationRunConfiguration({
  /// Restore behavior of a restarting application. See `applicationRestoreConfiguration` Block below.
  final pulumi.Input<
    ApplicationApplicationConfigurationRunConfigurationApplicationRestoreConfiguration?
  >?
  applicationRestoreConfiguration,

  /// Starting parameters for a Flink-based application. See `flinkRunConfiguration` Block below.
  final pulumi.Input<
    ApplicationApplicationConfigurationRunConfigurationFlinkRunConfiguration?
  >?
  flinkRunConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationRestoreConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfigurationRunConfigurationApplicationRestoreConfiguration,
            Map<String, dynamic>
          >(applicationRestoreConfiguration, (value) => value.toMap()),
      'flinkRunConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfigurationRunConfigurationFlinkRunConfiguration,
            Map<String, dynamic>
          >(flinkRunConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationRestoreConfiguration: pulumi.decodeOptionalObjectInput(
        map['applicationRestoreConfiguration'],
        ApplicationApplicationConfigurationRunConfigurationApplicationRestoreConfiguration
            .fromMap,
      ),
      flinkRunConfiguration: pulumi.decodeOptionalObjectInput(
        map['flinkRunConfiguration'],
        ApplicationApplicationConfigurationRunConfigurationFlinkRunConfiguration
            .fromMap,
      ),
    );
  }
}
