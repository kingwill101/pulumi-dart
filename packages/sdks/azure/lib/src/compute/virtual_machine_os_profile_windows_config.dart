// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_os_profile_windows_config_additional_unattend_config.dart';
import 'virtual_machine_os_profile_windows_config_winrm.dart';

class const VirtualMachineOsProfileWindowsConfig({
  /// An `additionalUnattendConfig` block as defined below.
  final pulumi.Input<
    List<VirtualMachineOsProfileWindowsConfigAdditionalUnattendConfig>?
  >?
  additionalUnattendConfigs,

  /// Are automatic updates enabled on this Virtual Machine? Defaults to `false`.
  final pulumi.Input<bool?>? enableAutomaticUpgrades,

  /// Should the Azure Virtual Machine Guest Agent be installed on this Virtual Machine? Defaults to `false`.
  ///
  /// &gt; **NOTE:** This is different from the Default value used for this field within Azure.
  final pulumi.Input<bool?>? provisionVmAgent,

  /// Specifies the time zone of the virtual machine, [the possible values are defined here](https://jackstromberg.com/2017/01/list-of-time-zones-consumed-by-azure/). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? timezone,

  /// One or more `winrm` blocks as defined below.
  final pulumi.Input<List<VirtualMachineOsProfileWindowsConfigWinrm>?>? winrms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalUnattendConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachineOsProfileWindowsConfigAdditionalUnattendConfig>,
            List<Map<String, dynamic>>
          >(
            additionalUnattendConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineOsProfileWindowsConfigAdditionalUnattendConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableAutomaticUpgrades': ?enableAutomaticUpgrades,
      'provisionVmAgent': ?provisionVmAgent,
      'timezone': ?timezone,
      'winrms':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachineOsProfileWindowsConfigWinrm>,
            List<Map<String, dynamic>>
          >(
            winrms,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineOsProfileWindowsConfigWinrm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalUnattendConfigs: pulumi.decodeOptionalInput(
        map['additionalUnattendConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachineOsProfileWindowsConfigAdditionalUnattendConfig.fromMap,
        ),
      ),
      enableAutomaticUpgrades: pulumi.decodeOptionalInput(
        map['enableAutomaticUpgrades'],
        pulumi.decodeBool,
      ),
      provisionVmAgent: pulumi.decodeOptionalInput(
        map['provisionVmAgent'],
        pulumi.decodeBool,
      ),
      timezone: pulumi.decodeOptionalInput(
        map['timezone'],
        pulumi.decodeString,
      ),
      winrms: pulumi.decodeOptionalInput(
        map['winrms'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachineOsProfileWindowsConfigWinrm.fromMap,
        ),
      ),
    );
  }
}
