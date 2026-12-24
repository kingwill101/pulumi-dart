// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'primary_step_response.dart';

/// Details when multiple steps are run with the same configuration as a group.
class const MultiStepResponse({
  /// Unique int given to each step. Ranges from 0(inclusive) to total number of steps(exclusive). The primary step is 0.
  required final pulumi.Input<int> multistepNumber,

  /// Present if it is a primary (original) step.
  required final pulumi.Input<PrimaryStepResponse> primaryStep,

  /// Step Id of the primary (original) step, which might be this step.
  required final pulumi.Input<String> primaryStepId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'multistepNumber': multistepNumber,
      'primaryStep':
          pulumi.Input.mapInputValue<PrimaryStepResponse, Map<String, dynamic>>(
            primaryStep,
            (value) => value.toMap(),
          ),
      'primaryStepId': primaryStepId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      multistepNumber: pulumi.decodeInput(
        map['multistepNumber'],
        pulumi.decodeInt,
      ),
      primaryStep: pulumi.decodeObjectInput(
        map['primaryStep'],
        PrimaryStepResponse.fromMap,
      ),
      primaryStepId: pulumi.decodeInput(
        map['primaryStepId'],
        pulumi.decodeString,
      ),
    );
  }
}
