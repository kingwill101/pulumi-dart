// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowOnExceptionStepCustomStepDetails({
  /// Name of the step, used as an identifier.
  final pulumi.Input<String?>? name,

  /// File to use as input to the workflow step: either the output from the previous step, or the originally uploaded file for the workflow. Enter `${previous.file}` to use the previous file as the input. In this case, this workflow step uses the output file from the previous workflow step as input. This is the default value. Enter `${original.file}` to use the originally-uploaded file location as input for this step.
  final pulumi.Input<String?>? sourceFileLocation,

  /// ARN for the lambda function that is being called.
  final pulumi.Input<String?>? target,

  /// Timeout, in seconds, for the step.
  final pulumi.Input<int?>? timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'sourceFileLocation': ?sourceFileLocation,
      'target': ?target,
      'timeoutSeconds': ?timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sourceFileLocation: pulumi.decodeOptionalInput(
        map['sourceFileLocation'],
        pulumi.decodeString,
      ),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      timeoutSeconds: pulumi.decodeOptionalInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
