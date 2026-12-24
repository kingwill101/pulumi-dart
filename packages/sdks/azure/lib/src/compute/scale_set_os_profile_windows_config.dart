// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scale_set_os_profile_windows_config_additional_unattend_config.dart';
import 'scale_set_os_profile_windows_config_winrm.dart';

class const ScaleSetOsProfileWindowsConfig({
  /// An `additionalUnattendConfig` block as documented below.
  final pulumi.Input<
    List<ScaleSetOsProfileWindowsConfigAdditionalUnattendConfig>?
  >?
  additionalUnattendConfigs,

  /// Indicates whether virtual machines in the scale set are enabled for automatic updates.
  final pulumi.Input<bool?>? enableAutomaticUpgrades,

  /// Indicates whether virtual machine agent should be provisioned on the virtual machines in the scale set.
  final pulumi.Input<bool?>? provisionVmAgent,

  /// A collection of `winrm` blocks as documented below.
  final pulumi.Input<List<ScaleSetOsProfileWindowsConfigWinrm>?>? winrms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalUnattendConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScaleSetOsProfileWindowsConfigAdditionalUnattendConfig>,
            List<Map<String, dynamic>>
          >(
            additionalUnattendConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ScaleSetOsProfileWindowsConfigAdditionalUnattendConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableAutomaticUpgrades': ?enableAutomaticUpgrades,
      'provisionVmAgent': ?provisionVmAgent,
      'winrms':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScaleSetOsProfileWindowsConfigWinrm>,
            List<Map<String, dynamic>>
          >(
            winrms,
            (value) =>
                pulumi.Input.encodeList<
                  ScaleSetOsProfileWindowsConfigWinrm,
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
          ScaleSetOsProfileWindowsConfigAdditionalUnattendConfig.fromMap,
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
      winrms: pulumi.decodeOptionalInput(
        map['winrms'],
        (value) => pulumi.decodeObjectList(
          value,
          ScaleSetOsProfileWindowsConfigWinrm.fromMap,
        ),
      ),
    );
  }
}
