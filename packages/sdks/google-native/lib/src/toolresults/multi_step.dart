// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'primary_step.dart';

/// Details when multiple steps are run with the same configuration as a group.
class const MultiStep({
  /// Unique int given to each step. Ranges from 0(inclusive) to total number of steps(exclusive). The primary step is 0.
  final pulumi.Input<int?>? multistepNumber,

  /// Present if it is a primary (original) step.
  final pulumi.Input<PrimaryStep?>? primaryStep,

  /// Step Id of the primary (original) step, which might be this step.
  final pulumi.Input<String?>? primaryStepId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'multistepNumber': ?multistepNumber,
      'primaryStep':
          ?pulumi.Input.mapOptionalInputValue<
            PrimaryStep,
            Map<String, dynamic>
          >(primaryStep, (value) => value.toMap()),
      'primaryStepId': ?primaryStepId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      multistepNumber: pulumi.decodeOptionalInput(
        map['multistepNumber'],
        pulumi.decodeInt,
      ),
      primaryStep: pulumi.decodeOptionalObjectInput(
        map['primaryStep'],
        PrimaryStep.fromMap,
      ),
      primaryStepId: pulumi.decodeOptionalInput(
        map['primaryStepId'],
        pulumi.decodeString,
      ),
    );
  }
}
