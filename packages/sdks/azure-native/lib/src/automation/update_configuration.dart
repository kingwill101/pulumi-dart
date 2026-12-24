// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_properties.dart';
import 'operating_system_type.dart';
import 'target_properties.dart';
import 'windows_properties.dart';

/// Update specific properties of the software update configuration.
class const UpdateConfiguration({
  /// List of azure resource Ids for azure virtual machines targeted by the software update configuration.
  final pulumi.Input<List<String>?>? azureVirtualMachines,

  /// Maximum time allowed for the software update configuration run. Duration needs to be specified using the format PT[n]H[n]M[n]S as per ISO8601
  final pulumi.Input<String?>? duration,

  /// Linux specific update configuration.
  final pulumi.Input<LinuxProperties?>? linux,

  /// List of names of non-azure machines targeted by the software update configuration.
  final pulumi.Input<List<String>?>? nonAzureComputerNames,

  /// operating system of target machines
  required final pulumi.Input<OperatingSystemType> operatingSystem,

  /// Group targets for the software update configuration.
  final pulumi.Input<TargetProperties?>? targets,

  /// Windows specific update configuration.
  final pulumi.Input<WindowsProperties?>? windows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureVirtualMachines': ?azureVirtualMachines,
      'duration': ?duration,
      'linux':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxProperties,
            Map<String, dynamic>
          >(linux, (value) => value.toMap()),
      'nonAzureComputerNames': ?nonAzureComputerNames,
      'operatingSystem':
          pulumi.Input.mapInputValue<OperatingSystemType, String>(
            operatingSystem,
            (value) => value.wireValue,
          ),
      'targets':
          ?pulumi.Input.mapOptionalInputValue<
            TargetProperties,
            Map<String, dynamic>
          >(targets, (value) => value.toMap()),
      'windows':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsProperties,
            Map<String, dynamic>
          >(windows, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureVirtualMachines: pulumi.decodeOptionalInput(
        map['azureVirtualMachines'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      linux: pulumi.decodeOptionalObjectInput(
        map['linux'],
        LinuxProperties.fromMap,
      ),
      nonAzureComputerNames: pulumi.decodeOptionalInput(
        map['nonAzureComputerNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      operatingSystem: pulumi.decodeEnumInput(
        map['operatingSystem'],
        OperatingSystemType.fromValue,
      ),
      targets: pulumi.decodeOptionalObjectInput(
        map['targets'],
        TargetProperties.fromMap,
      ),
      windows: pulumi.decodeOptionalObjectInput(
        map['windows'],
        WindowsProperties.fromMap,
      ),
    );
  }
}
