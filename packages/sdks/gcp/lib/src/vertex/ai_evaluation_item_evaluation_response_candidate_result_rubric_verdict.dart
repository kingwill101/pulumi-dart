// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiEvaluationItemEvaluationResponseCandidateResultRubricVerdict({
  /// (Output)
  /// The full rubric definition that was evaluated, as a JSON string.
  final pulumi.Input<String?>? evaluatedRubric,

  /// (Output)
  /// Human-readable reasoning for the verdict.
  final pulumi.Input<String?>? reasoning,

  /// (Output)
  /// Outcome of the evaluation against the rubric.
  final pulumi.Input<bool?>? verdict,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evaluatedRubric': ?evaluatedRubric,
      'reasoning': ?reasoning,
      'verdict': ?verdict,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evaluatedRubric: pulumi.decodeOptionalInput(
        map['evaluatedRubric'],
        pulumi.decodeString,
      ),
      reasoning: pulumi.decodeOptionalInput(
        map['reasoning'],
        pulumi.decodeString,
      ),
      verdict: pulumi.decodeOptionalInput(map['verdict'], pulumi.decodeBool),
    );
  }
}
