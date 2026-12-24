// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apt_settings_response_osconfig_v1beta.dart';
import 'exec_step_response_osconfig_v1beta.dart';
import 'windows_update_settings_response_osconfig_v1beta.dart';
import 'yum_settings_response_osconfig_v1beta.dart';
import 'zypper_settings_response_osconfig_v1beta.dart';

/// Patch configuration specifications. Contains details on how to apply the patch(es) to a VM instance.
class const PatchConfigResponseOsconfigV1beta({
  /// Apt update settings. Use this setting to override the default `apt` patch rules.
  required final pulumi.Input<AptSettingsResponseOsconfigV1beta> apt,

  /// Goo update settings. Use this setting to override the default `goo` patch rules.
  required final pulumi.Input<Map<String, dynamic>> goo,

  /// Allows the patch job to run on Managed instance groups (MIGs).
  required final pulumi.Input<bool> migInstancesAllowed,

  /// The `ExecStep` to run after the patch update.
  required final pulumi.Input<ExecStepResponseOsconfigV1beta> postStep,

  /// The `ExecStep` to run before the patch update.
  required final pulumi.Input<ExecStepResponseOsconfigV1beta> preStep,

  /// Post-patch reboot settings.
  required final pulumi.Input<String> rebootConfig,

  /// Windows update settings. Use this override the default windows patch rules.
  required final pulumi.Input<WindowsUpdateSettingsResponseOsconfigV1beta>
  windowsUpdate,

  /// Yum update settings. Use this setting to override the default `yum` patch rules.
  required final pulumi.Input<YumSettingsResponseOsconfigV1beta> yum,

  /// Zypper update settings. Use this setting to override the default `zypper` patch rules.
  required final pulumi.Input<ZypperSettingsResponseOsconfigV1beta> zypper,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apt':
          pulumi.Input.mapInputValue<
            AptSettingsResponseOsconfigV1beta,
            Map<String, dynamic>
          >(apt, (value) => value.toMap()),
      'goo': goo,
      'migInstancesAllowed': migInstancesAllowed,
      'postStep':
          pulumi.Input.mapInputValue<
            ExecStepResponseOsconfigV1beta,
            Map<String, dynamic>
          >(postStep, (value) => value.toMap()),
      'preStep':
          pulumi.Input.mapInputValue<
            ExecStepResponseOsconfigV1beta,
            Map<String, dynamic>
          >(preStep, (value) => value.toMap()),
      'rebootConfig': rebootConfig,
      'windowsUpdate':
          pulumi.Input.mapInputValue<
            WindowsUpdateSettingsResponseOsconfigV1beta,
            Map<String, dynamic>
          >(windowsUpdate, (value) => value.toMap()),
      'yum':
          pulumi.Input.mapInputValue<
            YumSettingsResponseOsconfigV1beta,
            Map<String, dynamic>
          >(yum, (value) => value.toMap()),
      'zypper':
          pulumi.Input.mapInputValue<
            ZypperSettingsResponseOsconfigV1beta,
            Map<String, dynamic>
          >(zypper, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apt: pulumi.decodeObjectInput(
        map['apt'],
        AptSettingsResponseOsconfigV1beta.fromMap,
      ),
      goo: pulumi.decodeInput(
        map['goo'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      migInstancesAllowed: pulumi.decodeInput(
        map['migInstancesAllowed'],
        pulumi.decodeBool,
      ),
      postStep: pulumi.decodeObjectInput(
        map['postStep'],
        ExecStepResponseOsconfigV1beta.fromMap,
      ),
      preStep: pulumi.decodeObjectInput(
        map['preStep'],
        ExecStepResponseOsconfigV1beta.fromMap,
      ),
      rebootConfig: pulumi.decodeInput(
        map['rebootConfig'],
        pulumi.decodeString,
      ),
      windowsUpdate: pulumi.decodeObjectInput(
        map['windowsUpdate'],
        WindowsUpdateSettingsResponseOsconfigV1beta.fromMap,
      ),
      yum: pulumi.decodeObjectInput(
        map['yum'],
        YumSettingsResponseOsconfigV1beta.fromMap,
      ),
      zypper: pulumi.decodeObjectInput(
        map['zypper'],
        ZypperSettingsResponseOsconfigV1beta.fromMap,
      ),
    );
  }
}
