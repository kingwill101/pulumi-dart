// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_properties_linux_configuration.dart';
import 'virtual_machine_properties_windows_configuration.dart';

/// OsProfile - describes the configuration of the operating system and sets login data
class const VirtualMachinePropertiesOsProfile({
  /// AdminPassword - admin password
  final pulumi.Input<String?>? adminPassword,

  /// AdminUsername - admin username
  final pulumi.Input<String?>? adminUsername,

  /// ComputerName - name of the compute
  final pulumi.Input<String?>? computerName,

  /// LinuxConfiguration - linux specific configuration values for the virtual machine
  final pulumi.Input<VirtualMachinePropertiesLinuxConfiguration?>?
  linuxConfiguration,

  /// OsType - string specifying whether the OS is Linux or Windows
  final pulumi.Input<dynamic>? osType,

  /// Windows Configuration for the virtual machine
  final pulumi.Input<VirtualMachinePropertiesWindowsConfiguration?>?
  windowsConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminPassword': ?adminPassword,
      'adminUsername': ?adminUsername,
      'computerName': ?computerName,
      'linuxConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinePropertiesLinuxConfiguration,
            Map<String, dynamic>
          >(linuxConfiguration, (value) => value.toMap()),
      'osType': ?osType,
      'windowsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinePropertiesWindowsConfiguration,
            Map<String, dynamic>
          >(windowsConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminPassword: pulumi.decodeOptionalInput(
        map['adminPassword'],
        pulumi.decodeString,
      ),
      adminUsername: pulumi.decodeOptionalInput(
        map['adminUsername'],
        pulumi.decodeString,
      ),
      computerName: pulumi.decodeOptionalInput(
        map['computerName'],
        pulumi.decodeString,
      ),
      linuxConfiguration: pulumi.decodeOptionalObjectInput(
        map['linuxConfiguration'],
        VirtualMachinePropertiesLinuxConfiguration.fromMap,
      ),
      osType: pulumi.decodeOptionalInput(map['osType'], (value) => value),
      windowsConfiguration: pulumi.decodeOptionalObjectInput(
        map['windowsConfiguration'],
        VirtualMachinePropertiesWindowsConfiguration.fromMap,
      ),
    );
  }
}
