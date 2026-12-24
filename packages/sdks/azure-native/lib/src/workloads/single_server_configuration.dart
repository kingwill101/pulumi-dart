// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_configuration.dart';
import 'network_configuration.dart';
import 'single_server_full_resource_names.dart';
import 'virtual_machine_configuration.dart';

/// Gets or sets the single server configuration. For prerequisites for creating the infrastructure, please see [here](https://go.microsoft.com/fwlink/?linkid=2212611&amp;clcid=0x409)
class const SingleServerConfiguration({
  /// The application resource group where SAP system resources will be deployed.
  required final pulumi.Input<String> appResourceGroup,

  /// The set of custom names to be used for underlying azure resources that are part of the SAP system.
  final pulumi.Input<SingleServerFullResourceNames?>? customResourceNames,

  /// The database type.
  final pulumi.Input<dynamic>? databaseType,

  /// Gets or sets the disk configuration.
  final pulumi.Input<DiskConfiguration?>? dbDiskConfiguration,

  /// The type of SAP deployment, single server or Three tier.
  /// Expected value is 'SingleServer'.
  required final pulumi.Input<String> deploymentType,

  /// Network configuration for the server
  final pulumi.Input<NetworkConfiguration?>? networkConfiguration,

  /// The subnet id.
  required final pulumi.Input<String> subnetId,

  /// Gets or sets the virtual machine configuration.
  required final pulumi.Input<VirtualMachineConfiguration>
  virtualMachineConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appResourceGroup': appResourceGroup,
      'customResourceNames':
          ?pulumi.Input.mapOptionalInputValue<
            SingleServerFullResourceNames,
            Map<String, dynamic>
          >(customResourceNames, (value) => value.toMap()),
      'databaseType': ?databaseType,
      'dbDiskConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DiskConfiguration,
            Map<String, dynamic>
          >(dbDiskConfiguration, (value) => value.toMap()),
      'deploymentType': deploymentType,
      'networkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConfiguration,
            Map<String, dynamic>
          >(networkConfiguration, (value) => value.toMap()),
      'subnetId': subnetId,
      'virtualMachineConfiguration':
          pulumi.Input.mapInputValue<
            VirtualMachineConfiguration,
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
        SingleServerFullResourceNames.fromMap,
      ),
      databaseType: pulumi.decodeOptionalInput(
        map['databaseType'],
        (value) => value,
      ),
      dbDiskConfiguration: pulumi.decodeOptionalObjectInput(
        map['dbDiskConfiguration'],
        DiskConfiguration.fromMap,
      ),
      deploymentType: pulumi.decodeInput(
        map['deploymentType'],
        pulumi.decodeString,
      ),
      networkConfiguration: pulumi.decodeOptionalObjectInput(
        map['networkConfiguration'],
        NetworkConfiguration.fromMap,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      virtualMachineConfiguration: pulumi.decodeObjectInput(
        map['virtualMachineConfiguration'],
        VirtualMachineConfiguration.fromMap,
      ),
    );
  }
}
