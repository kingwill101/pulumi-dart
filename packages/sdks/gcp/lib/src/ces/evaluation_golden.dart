// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_golden_turn.dart';

class const EvaluationGolden({
  /// The evaluation expectations to evaluate the replayed conversation against. Format: projects/{project}/locations/{location}/apps/{app}/evaluationExpectations/{evaluationExpectation}
  final pulumi.Input<List<String>?>? evaluationExpectations,

  /// The golden turns required to replay a golden conversation.
  /// Structure is documented below.
  required final pulumi.Input<List<EvaluationGoldenTurn>> turns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evaluationExpectations': ?evaluationExpectations,
      'turns':
          pulumi.Input.mapInputValue<
            List<EvaluationGoldenTurn>,
            List<Map<String, dynamic>>
          >(
            turns,
            (value) =>
                pulumi.Input.encodeList<
                  EvaluationGoldenTurn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evaluationExpectations: pulumi.decodeOptionalInput(
        map['evaluationExpectations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      turns: pulumi.decodeInput(
        map['turns'],
        (value) => pulumi.decodeObjectList(value, EvaluationGoldenTurn.fromMap),
      ),
    );
  }
}
