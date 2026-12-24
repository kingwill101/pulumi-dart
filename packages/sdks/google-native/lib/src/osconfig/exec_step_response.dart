// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exec_step_config_response.dart';

/// A step that runs an executable for a PatchJob.
class const ExecStepResponse({
  /// The ExecStepConfig for all Linux VMs targeted by the PatchJob.
  required final pulumi.Input<ExecStepConfigResponse> linuxExecStepConfig,

  /// The ExecStepConfig for all Windows VMs targeted by the PatchJob.
  required final pulumi.Input<ExecStepConfigResponse> windowsExecStepConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linuxExecStepConfig':
          pulumi.Input.mapInputValue<
            ExecStepConfigResponse,
            Map<String, dynamic>
          >(linuxExecStepConfig, (value) => value.toMap()),
      'windowsExecStepConfig':
          pulumi.Input.mapInputValue<
            ExecStepConfigResponse,
            Map<String, dynamic>
          >(windowsExecStepConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linuxExecStepConfig: pulumi.decodeObjectInput(
        map['linuxExecStepConfig'],
        ExecStepConfigResponse.fromMap,
      ),
      windowsExecStepConfig: pulumi.decodeObjectInput(
        map['windowsExecStepConfig'],
        ExecStepConfigResponse.fromMap,
      ),
    );
  }
}
