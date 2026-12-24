// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MaintenanceWindowTaskTaskInvocationParametersStepFunctionsParameters({
  /// The inputs for the STEP_FUNCTION task.
  final pulumi.Input<String?>? input,

  /// The name of the STEP_FUNCTION task.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'input': ?input, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      input: pulumi.decodeOptionalInput(map['input'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
