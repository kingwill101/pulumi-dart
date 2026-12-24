// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apt_settings.dart';
import 'exec_step.dart';
import 'patch_config_reboot_config.dart';
import 'windows_update_settings.dart';
import 'yum_settings.dart';
import 'zypper_settings.dart';

/// Patch configuration specifications. Contains details on how to apply the patch(es) to a VM instance.
class const PatchConfig({
  /// Apt update settings. Use this setting to override the default `apt` patch rules.
  final pulumi.Input<AptSettings?>? apt,

  /// Goo update settings. Use this setting to override the default `goo` patch rules.
  final pulumi.Input<Map<String, dynamic>?>? goo,

  /// Allows the patch job to run on Managed instance groups (MIGs).
  final pulumi.Input<bool?>? migInstancesAllowed,

  /// The `ExecStep` to run after the patch update.
  final pulumi.Input<ExecStep?>? postStep,

  /// The `ExecStep` to run before the patch update.
  final pulumi.Input<ExecStep?>? preStep,

  /// Post-patch reboot settings.
  final pulumi.Input<PatchConfigRebootConfig?>? rebootConfig,

  /// Windows update settings. Use this override the default windows patch rules.
  final pulumi.Input<WindowsUpdateSettings?>? windowsUpdate,

  /// Yum update settings. Use this setting to override the default `yum` patch rules.
  final pulumi.Input<YumSettings?>? yum,

  /// Zypper update settings. Use this setting to override the default `zypper` patch rules.
  final pulumi.Input<ZypperSettings?>? zypper,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apt':
          ?pulumi.Input.mapOptionalInputValue<
            AptSettings,
            Map<String, dynamic>
          >(apt, (value) => value.toMap()),
      'goo': ?goo,
      'migInstancesAllowed': ?migInstancesAllowed,
      'postStep':
          ?pulumi.Input.mapOptionalInputValue<ExecStep, Map<String, dynamic>>(
            postStep,
            (value) => value.toMap(),
          ),
      'preStep':
          ?pulumi.Input.mapOptionalInputValue<ExecStep, Map<String, dynamic>>(
            preStep,
            (value) => value.toMap(),
          ),
      'rebootConfig':
          ?pulumi.Input.mapOptionalInputValue<PatchConfigRebootConfig, String>(
            rebootConfig,
            (value) => value.wireValue,
          ),
      'windowsUpdate':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsUpdateSettings,
            Map<String, dynamic>
          >(windowsUpdate, (value) => value.toMap()),
      'yum':
          ?pulumi.Input.mapOptionalInputValue<
            YumSettings,
            Map<String, dynamic>
          >(yum, (value) => value.toMap()),
      'zypper':
          ?pulumi.Input.mapOptionalInputValue<
            ZypperSettings,
            Map<String, dynamic>
          >(zypper, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apt: pulumi.decodeOptionalObjectInput(map['apt'], AptSettings.fromMap),
      goo: pulumi.decodeOptionalInput(
        map['goo'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      migInstancesAllowed: pulumi.decodeOptionalInput(
        map['migInstancesAllowed'],
        pulumi.decodeBool,
      ),
      postStep: pulumi.decodeOptionalObjectInput(
        map['postStep'],
        ExecStep.fromMap,
      ),
      preStep: pulumi.decodeOptionalObjectInput(
        map['preStep'],
        ExecStep.fromMap,
      ),
      rebootConfig: pulumi.decodeEnumOptionalInput(
        map['rebootConfig'],
        PatchConfigRebootConfig.fromValue,
      ),
      windowsUpdate: pulumi.decodeOptionalObjectInput(
        map['windowsUpdate'],
        WindowsUpdateSettings.fromMap,
      ),
      yum: pulumi.decodeOptionalObjectInput(map['yum'], YumSettings.fromMap),
      zypper: pulumi.decodeOptionalObjectInput(
        map['zypper'],
        ZypperSettings.fromMap,
      ),
    );
  }
}
