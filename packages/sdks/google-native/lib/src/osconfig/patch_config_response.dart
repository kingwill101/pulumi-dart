// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apt_settings_response.dart';
import 'exec_step_response.dart';
import 'windows_update_settings_response.dart';
import 'yum_settings_response.dart';
import 'zypper_settings_response.dart';

/// Patch configuration specifications. Contains details on how to apply the patch(es) to a VM instance.
class const PatchConfigResponse({
  /// Apt update settings. Use this setting to override the default `apt` patch rules.
  required final pulumi.Input<AptSettingsResponse> apt,

  /// Goo update settings. Use this setting to override the default `goo` patch rules.
  required final pulumi.Input<Map<String, dynamic>> goo,

  /// Allows the patch job to run on Managed instance groups (MIGs).
  required final pulumi.Input<bool> migInstancesAllowed,

  /// The `ExecStep` to run after the patch update.
  required final pulumi.Input<ExecStepResponse> postStep,

  /// The `ExecStep` to run before the patch update.
  required final pulumi.Input<ExecStepResponse> preStep,

  /// Post-patch reboot settings.
  required final pulumi.Input<String> rebootConfig,

  /// Windows update settings. Use this override the default windows patch rules.
  required final pulumi.Input<WindowsUpdateSettingsResponse> windowsUpdate,

  /// Yum update settings. Use this setting to override the default `yum` patch rules.
  required final pulumi.Input<YumSettingsResponse> yum,

  /// Zypper update settings. Use this setting to override the default `zypper` patch rules.
  required final pulumi.Input<ZypperSettingsResponse> zypper,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apt':
          pulumi.Input.mapInputValue<AptSettingsResponse, Map<String, dynamic>>(
            apt,
            (value) => value.toMap(),
          ),
      'goo': goo,
      'migInstancesAllowed': migInstancesAllowed,
      'postStep':
          pulumi.Input.mapInputValue<ExecStepResponse, Map<String, dynamic>>(
            postStep,
            (value) => value.toMap(),
          ),
      'preStep':
          pulumi.Input.mapInputValue<ExecStepResponse, Map<String, dynamic>>(
            preStep,
            (value) => value.toMap(),
          ),
      'rebootConfig': rebootConfig,
      'windowsUpdate':
          pulumi.Input.mapInputValue<
            WindowsUpdateSettingsResponse,
            Map<String, dynamic>
          >(windowsUpdate, (value) => value.toMap()),
      'yum':
          pulumi.Input.mapInputValue<YumSettingsResponse, Map<String, dynamic>>(
            yum,
            (value) => value.toMap(),
          ),
      'zypper':
          pulumi.Input.mapInputValue<
            ZypperSettingsResponse,
            Map<String, dynamic>
          >(zypper, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apt: pulumi.decodeObjectInput(map['apt'], AptSettingsResponse.fromMap),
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
        ExecStepResponse.fromMap,
      ),
      preStep: pulumi.decodeObjectInput(
        map['preStep'],
        ExecStepResponse.fromMap,
      ),
      rebootConfig: pulumi.decodeInput(
        map['rebootConfig'],
        pulumi.decodeString,
      ),
      windowsUpdate: pulumi.decodeObjectInput(
        map['windowsUpdate'],
        WindowsUpdateSettingsResponse.fromMap,
      ),
      yum: pulumi.decodeObjectInput(map['yum'], YumSettingsResponse.fromMap),
      zypper: pulumi.decodeObjectInput(
        map['zypper'],
        ZypperSettingsResponse.fromMap,
      ),
    );
  }
}
