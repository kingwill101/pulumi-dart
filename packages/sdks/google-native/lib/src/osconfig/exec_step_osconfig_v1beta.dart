// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exec_step_config_osconfig_v1beta.dart';

/// A step that runs an executable for a PatchJob.
class const ExecStepOsconfigV1beta({
  /// The ExecStepConfig for all Linux VMs targeted by the PatchJob.
  final pulumi.Input<ExecStepConfigOsconfigV1beta?>? linuxExecStepConfig,

  /// The ExecStepConfig for all Windows VMs targeted by the PatchJob.
  final pulumi.Input<ExecStepConfigOsconfigV1beta?>? windowsExecStepConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linuxExecStepConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ExecStepConfigOsconfigV1beta,
            Map<String, dynamic>
          >(linuxExecStepConfig, (value) => value.toMap()),
      'windowsExecStepConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ExecStepConfigOsconfigV1beta,
            Map<String, dynamic>
          >(windowsExecStepConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linuxExecStepConfig: pulumi.decodeOptionalObjectInput(
        map['linuxExecStepConfig'],
        ExecStepConfigOsconfigV1beta.fromMap,
      ),
      windowsExecStepConfig: pulumi.decodeOptionalObjectInput(
        map['windowsExecStepConfig'],
        ExecStepConfigOsconfigV1beta.fromMap,
      ),
    );
  }
}
