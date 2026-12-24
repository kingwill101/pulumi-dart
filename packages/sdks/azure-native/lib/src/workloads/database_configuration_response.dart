// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_configuration_response.dart';
import 'virtual_machine_configuration_response.dart';

/// Gets or sets the database configuration.
class const DatabaseConfigurationResponse({
  /// The database type.
  final pulumi.Input<String?>? databaseType,

  /// Gets or sets the disk configuration.
  final pulumi.Input<DiskConfigurationResponse?>? diskConfiguration,

  /// The number of database VMs.
  required final pulumi.Input<double> instanceCount,

  /// The subnet id.
  required final pulumi.Input<String> subnetId,

  /// Gets or sets the virtual machine configuration.
  required final pulumi.Input<VirtualMachineConfigurationResponse>
  virtualMachineConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseType': ?databaseType,
      'diskConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DiskConfigurationResponse,
            Map<String, dynamic>
          >(diskConfiguration, (value) => value.toMap()),
      'instanceCount': instanceCount,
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
      databaseType: pulumi.decodeOptionalInput(
        map['databaseType'],
        pulumi.decodeString,
      ),
      diskConfiguration: pulumi.decodeOptionalObjectInput(
        map['diskConfiguration'],
        DiskConfigurationResponse.fromMap,
      ),
      instanceCount: pulumi.decodeInput(
        map['instanceCount'],
        pulumi.decodeNumber,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      virtualMachineConfiguration: pulumi.decodeObjectInput(
        map['virtualMachineConfiguration'],
        VirtualMachineConfigurationResponse.fromMap,
      ),
    );
  }
}
