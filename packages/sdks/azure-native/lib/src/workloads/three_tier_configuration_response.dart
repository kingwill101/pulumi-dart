// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_server_configuration_response.dart';
import 'central_server_configuration_response.dart';
import 'database_configuration_response.dart';
import 'high_availability_configuration_response.dart';
import 'network_configuration_response.dart';
import 'storage_configuration_response.dart';
import 'three_tier_full_resource_names_response.dart';

/// Gets or sets the three tier SAP configuration. For prerequisites for creating the infrastructure, please see [here](https://go.microsoft.com/fwlink/?linkid=2212611&amp;clcid=0x409)
class const ThreeTierConfigurationResponse({
  /// The application resource group where SAP system resources will be deployed.
  required final pulumi.Input<String> appResourceGroup,

  /// The application server configuration.
  required final pulumi.Input<ApplicationServerConfigurationResponse>
  applicationServer,

  /// The central server configuration.
  required final pulumi.Input<CentralServerConfigurationResponse> centralServer,

  /// The set of custom names to be used for underlying azure resources that are part of the SAP system.
  final pulumi.Input<ThreeTierFullResourceNamesResponse?>? customResourceNames,

  /// The database configuration.
  required final pulumi.Input<DatabaseConfigurationResponse> databaseServer,

  /// The type of SAP deployment, single server or Three tier.
  /// Expected value is 'ThreeTier'.
  required final pulumi.Input<String> deploymentType,

  /// The high availability configuration.
  final pulumi.Input<HighAvailabilityConfigurationResponse?>?
  highAvailabilityConfig,

  /// Network configuration common to all servers
  final pulumi.Input<NetworkConfigurationResponse?>? networkConfiguration,

  /// The storage configuration.
  final pulumi.Input<StorageConfigurationResponse?>? storageConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appResourceGroup': appResourceGroup,
      'applicationServer':
          pulumi.Input.mapInputValue<
            ApplicationServerConfigurationResponse,
            Map<String, dynamic>
          >(applicationServer, (value) => value.toMap()),
      'centralServer':
          pulumi.Input.mapInputValue<
            CentralServerConfigurationResponse,
            Map<String, dynamic>
          >(centralServer, (value) => value.toMap()),
      'customResourceNames':
          ?pulumi.Input.mapOptionalInputValue<
            ThreeTierFullResourceNamesResponse,
            Map<String, dynamic>
          >(customResourceNames, (value) => value.toMap()),
      'databaseServer':
          pulumi.Input.mapInputValue<
            DatabaseConfigurationResponse,
            Map<String, dynamic>
          >(databaseServer, (value) => value.toMap()),
      'deploymentType': deploymentType,
      'highAvailabilityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HighAvailabilityConfigurationResponse,
            Map<String, dynamic>
          >(highAvailabilityConfig, (value) => value.toMap()),
      'networkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConfigurationResponse,
            Map<String, dynamic>
          >(networkConfiguration, (value) => value.toMap()),
      'storageConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            StorageConfigurationResponse,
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
        ApplicationServerConfigurationResponse.fromMap,
      ),
      centralServer: pulumi.decodeObjectInput(
        map['centralServer'],
        CentralServerConfigurationResponse.fromMap,
      ),
      customResourceNames: pulumi.decodeOptionalObjectInput(
        map['customResourceNames'],
        ThreeTierFullResourceNamesResponse.fromMap,
      ),
      databaseServer: pulumi.decodeObjectInput(
        map['databaseServer'],
        DatabaseConfigurationResponse.fromMap,
      ),
      deploymentType: pulumi.decodeInput(
        map['deploymentType'],
        pulumi.decodeString,
      ),
      highAvailabilityConfig: pulumi.decodeOptionalObjectInput(
        map['highAvailabilityConfig'],
        HighAvailabilityConfigurationResponse.fromMap,
      ),
      networkConfiguration: pulumi.decodeOptionalObjectInput(
        map['networkConfiguration'],
        NetworkConfigurationResponse.fromMap,
      ),
      storageConfiguration: pulumi.decodeOptionalObjectInput(
        map['storageConfiguration'],
        StorageConfigurationResponse.fromMap,
      ),
    );
  }
}
