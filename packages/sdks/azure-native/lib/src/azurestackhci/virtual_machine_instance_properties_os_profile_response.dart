// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_instance_properties_os_profile_linux_configuration_response.dart';
import 'virtual_machine_instance_properties_os_profile_windows_configuration_response.dart';

/// OsProfile - describes the configuration of the operating system and sets login data
class const VirtualMachineInstancePropertiesOsProfileResponse({
  /// AdminUsername - admin username
  final pulumi.Input<String?>? adminUsername,

  /// ComputerName - name of the compute
  final pulumi.Input<String?>? computerName,

  /// LinuxConfiguration - linux specific configuration values for the virtual machine instance
  final pulumi.Input<
    VirtualMachineInstancePropertiesOsProfileLinuxConfigurationResponse?
  >?
  linuxConfiguration,

  /// Windows Configuration for the virtual machine instance
  final pulumi.Input<
    VirtualMachineInstancePropertiesOsProfileWindowsConfigurationResponse?
  >?
  windowsConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminUsername': ?adminUsername,
      'computerName': ?computerName,
      'linuxConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineInstancePropertiesOsProfileLinuxConfigurationResponse,
            Map<String, dynamic>
          >(linuxConfiguration, (value) => value.toMap()),
      'windowsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineInstancePropertiesOsProfileWindowsConfigurationResponse,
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
        VirtualMachineInstancePropertiesOsProfileLinuxConfigurationResponse
            .fromMap,
      ),
      windowsConfiguration: pulumi.decodeOptionalObjectInput(
        map['windowsConfiguration'],
        VirtualMachineInstancePropertiesOsProfileWindowsConfigurationResponse
            .fromMap,
      ),
    );
  }
}
