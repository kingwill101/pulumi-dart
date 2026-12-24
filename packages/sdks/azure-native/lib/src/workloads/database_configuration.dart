// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_configuration.dart';
import 'virtual_machine_configuration.dart';

/// Gets or sets the database configuration.
class const DatabaseConfiguration({
  /// The database type.
  final pulumi.Input<dynamic>? databaseType,

  /// Gets or sets the disk configuration.
  final pulumi.Input<DiskConfiguration?>? diskConfiguration,

  /// The number of database VMs.
  required final pulumi.Input<double> instanceCount,

  /// The subnet id.
  required final pulumi.Input<String> subnetId,

  /// Gets or sets the virtual machine configuration.
  required final pulumi.Input<VirtualMachineConfiguration>
  virtualMachineConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseType': ?databaseType,
      'diskConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DiskConfiguration,
            Map<String, dynamic>
          >(diskConfiguration, (value) => value.toMap()),
      'instanceCount': instanceCount,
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
      databaseType: pulumi.decodeOptionalInput(
        map['databaseType'],
        (value) => value,
      ),
      diskConfiguration: pulumi.decodeOptionalObjectInput(
        map['diskConfiguration'],
        DiskConfiguration.fromMap,
      ),
      instanceCount: pulumi.decodeInput(
        map['instanceCount'],
        pulumi.decodeNumber,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      virtualMachineConfiguration: pulumi.decodeObjectInput(
        map['virtualMachineConfiguration'],
        VirtualMachineConfiguration.fromMap,
      ),
    );
  }
}
