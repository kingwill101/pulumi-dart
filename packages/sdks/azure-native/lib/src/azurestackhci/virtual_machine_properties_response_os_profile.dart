// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_properties_response_linux_configuration.dart';
import 'virtual_machine_properties_response_windows_configuration.dart';

/// OsProfile - describes the configuration of the operating system and sets login data
class const VirtualMachinePropertiesResponseOsProfile({
  /// AdminUsername - admin username
  final pulumi.Input<String?>? adminUsername,

  /// ComputerName - name of the compute
  final pulumi.Input<String?>? computerName,

  /// LinuxConfiguration - linux specific configuration values for the virtual machine
  final pulumi.Input<VirtualMachinePropertiesResponseLinuxConfiguration?>?
  linuxConfiguration,

  /// OsType - string specifying whether the OS is Linux or Windows
  final pulumi.Input<String?>? osType,

  /// Windows Configuration for the virtual machine
  final pulumi.Input<VirtualMachinePropertiesResponseWindowsConfiguration?>?
  windowsConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminUsername': ?adminUsername,
      'computerName': ?computerName,
      'linuxConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinePropertiesResponseLinuxConfiguration,
            Map<String, dynamic>
          >(linuxConfiguration, (value) => value.toMap()),
      'osType': ?osType,
      'windowsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinePropertiesResponseWindowsConfiguration,
            Map<String, dynamic>
          >(windowsConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
        VirtualMachinePropertiesResponseLinuxConfiguration.fromMap,
      ),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      windowsConfiguration: pulumi.decodeOptionalObjectInput(
        map['windowsConfiguration'],
        VirtualMachinePropertiesResponseWindowsConfiguration.fromMap,
      ),
    );
  }
}
