// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a step of the workflow this execution is running.
class const StepResponseWorkflowexecutionsV1beta({
  /// Name of a routine within the workflow.
  required final pulumi.Input<String> routine,

  /// Name of a step within the routine.
  required final pulumi.Input<String> step,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'routine': routine, 'step': step};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      routine: pulumi.decodeInput(map['routine'], pulumi.decodeString),
      step: pulumi.decodeInput(map['step'], pulumi.decodeString),
    );
  }
}
