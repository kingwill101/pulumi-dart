// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'patch_deployment_patch_config_pre_step_linux_exec_step_config.dart';
import 'patch_deployment_patch_config_pre_step_windows_exec_step_config.dart';

class const PatchDeploymentPatchConfigPreStep({
  /// The ExecStepConfig for all Linux VMs targeted by the PatchJob.
  /// Structure is documented below.
  final pulumi.Input<PatchDeploymentPatchConfigPreStepLinuxExecStepConfig?>?
  linuxExecStepConfig,

  /// The ExecStepConfig for all Windows VMs targeted by the PatchJob.
  /// Structure is documented below.
  final pulumi.Input<PatchDeploymentPatchConfigPreStepWindowsExecStepConfig?>?
  windowsExecStepConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linuxExecStepConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PatchDeploymentPatchConfigPreStepLinuxExecStepConfig,
            Map<String, dynamic>
          >(linuxExecStepConfig, (value) => value.toMap()),
      'windowsExecStepConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PatchDeploymentPatchConfigPreStepWindowsExecStepConfig,
            Map<String, dynamic>
          >(windowsExecStepConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linuxExecStepConfig: pulumi.decodeOptionalObjectInput(
        map['linuxExecStepConfig'],
        PatchDeploymentPatchConfigPreStepLinuxExecStepConfig.fromMap,
      ),
      windowsExecStepConfig: pulumi.decodeOptionalObjectInput(
        map['windowsExecStepConfig'],
        PatchDeploymentPatchConfigPreStepWindowsExecStepConfig.fromMap,
      ),
    );
  }
}
