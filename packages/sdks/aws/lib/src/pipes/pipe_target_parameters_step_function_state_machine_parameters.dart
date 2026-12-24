// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipeTargetParametersStepFunctionStateMachineParameters({
  /// Whether to invoke the function synchronously or asynchronously. Valid Values: REQUEST_RESPONSE, FIRE_AND_FORGET.
  required final pulumi.Input<String> invocationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'invocationType': invocationType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      invocationType: pulumi.decodeInput(
        map['invocationType'],
        pulumi.decodeString,
      ),
    );
  }
}
