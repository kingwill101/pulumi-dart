// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_server_configuration.dart';
import 'central_server_configuration.dart';
import 'database_configuration.dart';
import 'high_availability_configuration.dart';
import 'network_configuration.dart';
import 'storage_configuration.dart';
import 'three_tier_full_resource_names.dart';

/// Gets or sets the three tier SAP configuration. For prerequisites for creating the infrastructure, please see [here](https://go.microsoft.com/fwlink/?linkid=2212611&amp;clcid=0x409)
class const ThreeTierConfiguration({
  /// The application resource group where SAP system resources will be deployed.
  required final pulumi.Input<String> appResourceGroup,

  /// The application server configuration.
  required final pulumi.Input<ApplicationServerConfiguration> applicationServer,

  /// The central server configuration.
  required final pulumi.Input<CentralServerConfiguration> centralServer,

  /// The set of custom names to be used for underlying azure resources that are part of the SAP system.
  final pulumi.Input<ThreeTierFullResourceNames?>? customResourceNames,

  /// The database configuration.
  required final pulumi.Input<DatabaseConfiguration> databaseServer,

  /// The type of SAP deployment, single server or Three tier.
  /// Expected value is 'ThreeTier'.
  required final pulumi.Input<String> deploymentType,

  /// The high availability configuration.
  final pulumi.Input<HighAvailabilityConfiguration?>? highAvailabilityConfig,

  /// Network configuration common to all servers
  final pulumi.Input<NetworkConfiguration?>? networkConfiguration,

  /// The storage configuration.
  final pulumi.Input<StorageConfiguration?>? storageConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appResourceGroup': appResourceGroup,
      'applicationServer':
          pulumi.Input.mapInputValue<
            ApplicationServerConfiguration,
            Map<String, dynamic>
          >(applicationServer, (value) => value.toMap()),
      'centralServer':
          pulumi.Input.mapInputValue<
            CentralServerConfiguration,
            Map<String, dynamic>
          >(centralServer, (value) => value.toMap()),
      'customResourceNames':
          ?pulumi.Input.mapOptionalInputValue<
            ThreeTierFullResourceNames,
            Map<String, dynamic>
          >(customResourceNames, (value) => value.toMap()),
      'databaseServer':
          pulumi.Input.mapInputValue<
            DatabaseConfiguration,
            Map<String, dynamic>
          >(databaseServer, (value) => value.toMap()),
      'deploymentType': deploymentType,
      'highAvailabilityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HighAvailabilityConfiguration,
            Map<String, dynamic>
          >(highAvailabilityConfig, (value) => value.toMap()),
      'networkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConfiguration,
            Map<String, dynamic>
          >(networkConfiguration, (value) => value.toMap()),
      'storageConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            StorageConfiguration,
            Map<String, dynamic>
          >(storageConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appResourceGroup: pulumi.decodeInput(
        map['appResourceGroup'],
        pulumi.decodeString,
      ),
      applicationServer: pulumi.decodeObjectInput(
        map['applicationServer'],
        ApplicationServerConfiguration.fromMap,
      ),
      centralServer: pulumi.decodeObjectInput(
        map['centralServer'],
        CentralServerConfiguration.fromMap,
      ),
      customResourceNames: pulumi.decodeOptionalObjectInput(
        map['customResourceNames'],
        ThreeTierFullResourceNames.fromMap,
      ),
      databaseServer: pulumi.decodeObjectInput(
        map['databaseServer'],
        DatabaseConfiguration.fromMap,
      ),
      deploymentType: pulumi.decodeInput(
        map['deploymentType'],
        pulumi.decodeString,
      ),
      highAvailabilityConfig: pulumi.decodeOptionalObjectInput(
        map['highAvailabilityConfig'],
        HighAvailabilityConfiguration.fromMap,
      ),
      networkConfiguration: pulumi.decodeOptionalObjectInput(
        map['networkConfiguration'],
        NetworkConfiguration.fromMap,
      ),
      storageConfiguration: pulumi.decodeOptionalObjectInput(
        map['storageConfiguration'],
        StorageConfiguration.fromMap,
      ),
    );
  }
}
