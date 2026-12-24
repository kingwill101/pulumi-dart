// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_properties_response.dart';
import 'target_properties_response.dart';
import 'windows_properties_response.dart';

/// Update specific properties of the software update configuration.
class const UpdateConfigurationResponse({
  /// List of azure resource Ids for azure virtual machines targeted by the software update configuration.
  final pulumi.Input<List<String>?>? azureVirtualMachines,

  /// Maximum time allowed for the software update configuration run. Duration needs to be specified using the format PT[n]H[n]M[n]S as per ISO8601
  final pulumi.Input<String?>? duration,

  /// Linux specific update configuration.
  final pulumi.Input<LinuxPropertiesResponse?>? linux,

  /// List of names of non-azure machines targeted by the software update configuration.
  final pulumi.Input<List<String>?>? nonAzureComputerNames,

  /// operating system of target machines
  required final pulumi.Input<String> operatingSystem,

  /// Group targets for the software update configuration.
  final pulumi.Input<TargetPropertiesResponse?>? targets,

  /// Windows specific update configuration.
  final pulumi.Input<WindowsPropertiesResponse?>? windows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureVirtualMachines': ?azureVirtualMachines,
      'duration': ?duration,
      'linux':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxPropertiesResponse,
            Map<String, dynamic>
          >(linux, (value) => value.toMap()),
      'nonAzureComputerNames': ?nonAzureComputerNames,
      'operatingSystem': operatingSystem,
      'targets':
          ?pulumi.Input.mapOptionalInputValue<
            TargetPropertiesResponse,
            Map<String, dynamic>
          >(targets, (value) => value.toMap()),
      'windows':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsPropertiesResponse,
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
        LinuxPropertiesResponse.fromMap,
      ),
      nonAzureComputerNames: pulumi.decodeOptionalInput(
        map['nonAzureComputerNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      operatingSystem: pulumi.decodeInput(
        map['operatingSystem'],
        pulumi.decodeString,
      ),
      targets: pulumi.decodeOptionalObjectInput(
        map['targets'],
        TargetPropertiesResponse.fromMap,
      ),
      windows: pulumi.decodeOptionalObjectInput(
        map['windows'],
        WindowsPropertiesResponse.fromMap,
      ),
    );
  }
}
