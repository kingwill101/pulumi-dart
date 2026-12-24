// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exec_step_config_response_osconfig_v1beta.dart';

/// A step that runs an executable for a PatchJob.
class const ExecStepResponseOsconfigV1beta({
  /// The ExecStepConfig for all Linux VMs targeted by the PatchJob.
  required final pulumi.Input<ExecStepConfigResponseOsconfigV1beta>
  linuxExecStepConfig,

  /// The ExecStepConfig for all Windows VMs targeted by the PatchJob.
  required final pulumi.Input<ExecStepConfigResponseOsconfigV1beta>
  windowsExecStepConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linuxExecStepConfig':
          pulumi.Input.mapInputValue<
            ExecStepConfigResponseOsconfigV1beta,
            Map<String, dynamic>
          >(linuxExecStepConfig, (value) => value.toMap()),
      'windowsExecStepConfig':
          pulumi.Input.mapInputValue<
            ExecStepConfigResponseOsconfigV1beta,
            Map<String, dynamic>
          >(windowsExecStepConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linuxExecStepConfig: pulumi.decodeObjectInput(
        map['linuxExecStepConfig'],
        ExecStepConfigResponseOsconfigV1beta.fromMap,
      ),
      windowsExecStepConfig: pulumi.decodeObjectInput(
        map['windowsExecStepConfig'],
        ExecStepConfigResponseOsconfigV1beta.fromMap,
      ),
    );
  }
}
