// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_application_configuration_application_code_configuration.dart';
import 'application_application_configuration_application_encryption_configuration.dart';
import 'application_application_configuration_application_snapshot_configuration.dart';
import 'application_application_configuration_environment_properties.dart';
import 'application_application_configuration_flink_application_configuration.dart';
import 'application_application_configuration_run_configuration.dart';
import 'application_application_configuration_sql_application_configuration.dart';
import 'application_application_configuration_vpc_configuration.dart';

class const ApplicationApplicationConfiguration({
  /// Code location and type parameters for the application. See `applicationCodeConfiguration` Block below.
  required final pulumi.Input<
    ApplicationApplicationConfigurationApplicationCodeConfiguration
  >
  applicationCodeConfiguration,

  /// Encryption configuration for the application. Use this to encrypt data at rest in the application. See `applicationEncryptionConfiguration` Block below.
  final pulumi.Input<
    ApplicationApplicationConfigurationApplicationEncryptionConfiguration?
  >?
  applicationEncryptionConfiguration,

  /// Snapshot configuration for a Flink-based application. See `applicationSnapshotConfiguration` Block below.
  final pulumi.Input<
    ApplicationApplicationConfigurationApplicationSnapshotConfiguration?
  >?
  applicationSnapshotConfiguration,

  /// Execution properties for a Flink-based application. See `environmentProperties` Block below.
  final pulumi.Input<ApplicationApplicationConfigurationEnvironmentProperties?>?
  environmentProperties,

  /// Configuration of a Flink-based application. See `flinkApplicationConfiguration` Block below.
  final pulumi.Input<
    ApplicationApplicationConfigurationFlinkApplicationConfiguration?
  >?
  flinkApplicationConfiguration,

  /// Starting properties for a Flink-based application. See `runConfiguration` Block below.
  final pulumi.Input<ApplicationApplicationConfigurationRunConfiguration?>?
  runConfiguration,

  /// Configuration of a SQL-based application. See `sqlApplicationConfiguration` Block below.
  final pulumi.Input<
    ApplicationApplicationConfigurationSqlApplicationConfiguration?
  >?
  sqlApplicationConfiguration,

  /// VPC configuration of a Flink-based application. See `vpcConfiguration` Block below.
  final pulumi.Input<ApplicationApplicationConfigurationVpcConfiguration?>?
  vpcConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationCodeConfiguration':
          pulumi.Input.mapInputValue<
            ApplicationApplicationConfigurationApplicationCodeConfiguration,
            Map<String, dynamic>
          >(applicationCodeConfiguration, (value) => value.toMap()),
      'applicationEncryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfigurationApplicationEncryptionConfiguration,
            Map<String, dynamic>
          >(applicationEncryptionConfiguration, (value) => value.toMap()),
      'applicationSnapshotConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfigurationApplicationSnapshotConfiguration,
            Map<String, dynamic>
          >(applicationSnapshotConfiguration, (value) => value.toMap()),
      'environmentProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfigurationEnvironmentProperties,
            Map<String, dynamic>
          >(environmentProperties, (value) => value.toMap()),
      'flinkApplicationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfigurationFlinkApplicationConfiguration,
            Map<String, dynamic>
          >(flinkApplicationConfiguration, (value) => value.toMap()),
      'runConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfigurationRunConfiguration,
            Map<String, dynamic>
          >(runConfiguration, (value) => value.toMap()),
      'sqlApplicationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfigurationSqlApplicationConfiguration,
            Map<String, dynamic>
          >(sqlApplicationConfiguration, (value) => value.toMap()),
      'vpcConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfigurationVpcConfiguration,
            Map<String, dynamic>
          >(vpcConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationCodeConfiguration: pulumi.decodeObjectInput(
        map['applicationCodeConfiguration'],
        ApplicationApplicationConfigurationApplicationCodeConfiguration.fromMap,
      ),
      applicationEncryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['applicationEncryptionConfiguration'],
        ApplicationApplicationConfigurationApplicationEncryptionConfiguration
            .fromMap,
      ),
      applicationSnapshotConfiguration: pulumi.decodeOptionalObjectInput(
        map['applicationSnapshotConfiguration'],
        ApplicationApplicationConfigurationApplicationSnapshotConfiguration
            .fromMap,
      ),
      environmentProperties: pulumi.decodeOptionalObjectInput(
        map['environmentProperties'],
        ApplicationApplicationConfigurationEnvironmentProperties.fromMap,
      ),
      flinkApplicationConfiguration: pulumi.decodeOptionalObjectInput(
        map['flinkApplicationConfiguration'],
        ApplicationApplicationConfigurationFlinkApplicationConfiguration
            .fromMap,
      ),
      runConfiguration: pulumi.decodeOptionalObjectInput(
        map['runConfiguration'],
        ApplicationApplicationConfigurationRunConfiguration.fromMap,
      ),
      sqlApplicationConfiguration: pulumi.decodeOptionalObjectInput(
        map['sqlApplicationConfiguration'],
        ApplicationApplicationConfigurationSqlApplicationConfiguration.fromMap,
      ),
      vpcConfiguration: pulumi.decodeOptionalObjectInput(
        map['vpcConfiguration'],
        ApplicationApplicationConfigurationVpcConfiguration.fromMap,
      ),
    );
  }
}
