// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exec_step_config.dart';

/// A step that runs an executable for a PatchJob.
class const ExecStep({
  /// The ExecStepConfig for all Linux VMs targeted by the PatchJob.
  final pulumi.Input<ExecStepConfig?>? linuxExecStepConfig,

  /// The ExecStepConfig for all Windows VMs targeted by the PatchJob.
  final pulumi.Input<ExecStepConfig?>? windowsExecStepConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linuxExecStepConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ExecStepConfig,
            Map<String, dynamic>
          >(linuxExecStepConfig, (value) => value.toMap()),
      'windowsExecStepConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ExecStepConfig,
            Map<String, dynamic>
          >(windowsExecStepConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linuxExecStepConfig: pulumi.decodeOptionalObjectInput(
        map['linuxExecStepConfig'],
        ExecStepConfig.fromMap,
      ),
      windowsExecStepConfig: pulumi.decodeOptionalObjectInput(
        map['windowsExecStepConfig'],
        ExecStepConfig.fromMap,
      ),
    );
  }
}
