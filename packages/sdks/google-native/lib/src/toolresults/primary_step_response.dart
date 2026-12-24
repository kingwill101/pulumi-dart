// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'individual_outcome_response.dart';

/// Stores rollup test status of multiple steps that were run as a group and outcome of each individual step.
class const PrimaryStepResponse({
  /// Step Id and outcome of each individual step.
  required final pulumi.Input<List<IndividualOutcomeResponse>>
  individualOutcome,

  /// Rollup test status of multiple steps that were run with the same configuration as a group.
  required final pulumi.Input<String> rollUp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'individualOutcome':
          pulumi.Input.mapInputValue<
            List<IndividualOutcomeResponse>,
            List<Map<String, dynamic>>
          >(
            individualOutcome,
            (value) =>
                pulumi.Input.encodeList<
                  IndividualOutcomeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rollUp': rollUp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      individualOutcome: pulumi.decodeInput(
        map['individualOutcome'],
        (value) =>
            pulumi.decodeObjectList(value, IndividualOutcomeResponse.fromMap),
      ),
      rollUp: pulumi.decodeInput(map['rollUp'], pulumi.decodeString),
    );
  }
}
