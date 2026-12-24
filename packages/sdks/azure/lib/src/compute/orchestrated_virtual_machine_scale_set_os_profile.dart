// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'orchestrated_virtual_machine_scale_set_os_profile_linux_configuration.dart';
import 'orchestrated_virtual_machine_scale_set_os_profile_windows_configuration.dart';

class const OrchestratedVirtualMachineScaleSetOsProfile({
  /// The Base64-Encoded Custom Data which should be used for this Virtual Machine Scale Set.
  ///
  /// &gt; **Note:** When Custom Data has been configured, it's not possible to remove it without tainting the Virtual Machine Scale Set, due to a limitation of the Azure API.
  final pulumi.Input<String?>? customData,

  /// A `linuxConfiguration` block as defined above.
  final pulumi.Input<
    OrchestratedVirtualMachineScaleSetOsProfileLinuxConfiguration?
  >?
  linuxConfiguration,

  /// A `windowsConfiguration` block as defined below.
  final pulumi.Input<
    OrchestratedVirtualMachineScaleSetOsProfileWindowsConfiguration?
  >?
  windowsConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customData': ?customData,
      'linuxConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OrchestratedVirtualMachineScaleSetOsProfileLinuxConfiguration,
            Map<String, dynamic>
          >(linuxConfiguration, (value) => value.toMap()),
      'windowsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OrchestratedVirtualMachineScaleSetOsProfileWindowsConfiguration,
            Map<String, dynamic>
          >(windowsConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customData: pulumi.decodeOptionalInput(
        map['customData'],
        pulumi.decodeString,
      ),
      linuxConfiguration: pulumi.decodeOptionalObjectInput(
        map['linuxConfiguration'],
        OrchestratedVirtualMachineScaleSetOsProfileLinuxConfiguration.fromMap,
      ),
      windowsConfiguration: pulumi.decodeOptionalObjectInput(
        map['windowsConfiguration'],
        OrchestratedVirtualMachineScaleSetOsProfileWindowsConfiguration.fromMap,
      ),
    );
  }
}
