// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_configuration_response.dart';
import 'network_configuration_response.dart';
import 'single_server_full_resource_names_response.dart';
import 'virtual_machine_configuration_response.dart';

/// Gets or sets the single server configuration. For prerequisites for creating the infrastructure, please see [here](https://go.microsoft.com/fwlink/?linkid=2212611&amp;clcid=0x409)
class const SingleServerConfigurationResponse({
  /// The application resource group where SAP system resources will be deployed.
  required final pulumi.Input<String> appResourceGroup,

  /// The set of custom names to be used for underlying azure resources that are part of the SAP system.
  final pulumi.Input<SingleServerFullResourceNamesResponse?>?
  customResourceNames,

  /// The database type.
  final pulumi.Input<String?>? databaseType,

  /// Gets or sets the disk configuration.
  final pulumi.Input<DiskConfigurationResponse?>? dbDiskConfiguration,

  /// The type of SAP deployment, single server or Three tier.
  /// Expected value is 'SingleServer'.
  required final pulumi.Input<String> deploymentType,

  /// Network configuration for the server
  final pulumi.Input<NetworkConfigurationResponse?>? networkConfiguration,

  /// The subnet id.
  required final pulumi.Input<String> subnetId,

  /// Gets or sets the virtual machine configuration.
  required final pulumi.Input<VirtualMachineConfigurationResponse>
  virtualMachineConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appResourceGroup': appResourceGroup,
      'customResourceNames':
          ?pulumi.Input.mapOptionalInputValue<
            SingleServerFullResourceNamesResponse,
            Map<String, dynamic>
          >(customResourceNames, (value) => value.toMap()),
      'databaseType': ?databaseType,
      'dbDiskConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DiskConfigurationResponse,
            Map<String, dynamic>
          >(dbDiskConfiguration, (value) => value.toMap()),
      'deploymentType': deploymentType,
      'networkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConfigurationResponse,
            Map<String, dynamic>
          >(networkConfiguration, (value) => value.toMap()),
      'subnetId': subnetId,
      'virtualMachineConfiguration':
          pulumi.Input.mapInputValue<
            VirtualMachineConfigurationResponse,
            Map<String, dynamic>
          >(virtualMachineConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appResourceGroup: pulumi.decodeInput(
        map['appResourceGroup'],
        pulumi.decodeString,
      ),
      customResourceNames: pulumi.decodeOptionalObjectInput(
        map['customResourceNames'],
        SingleServerFullResourceNamesResponse.fromMap,
      ),
      databaseType: pulumi.decodeOptionalInput(
        map['databaseType'],
        pulumi.decodeString,
      ),
      dbDiskConfiguration: pulumi.decodeOptionalObjectInput(
        map['dbDiskConfiguration'],
        DiskConfigurationResponse.fromMap,
      ),
      deploymentType: pulumi.decodeInput(
        map['deploymentType'],
        pulumi.decodeString,
      ),
      networkConfiguration: pulumi.decodeOptionalObjectInput(
        map['networkConfiguration'],
        NetworkConfigurationResponse.fromMap,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      virtualMachineConfiguration: pulumi.decodeObjectInput(
        map['virtualMachineConfiguration'],
        VirtualMachineConfigurationResponse.fromMap,
      ),
    );
  }
}
