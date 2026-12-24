// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_evaluation_item_evaluation_response_candidate_result_error.dart';
import 'ai_evaluation_item_evaluation_response_candidate_result_rubric_verdict.dart';

class const AiEvaluationItemEvaluationResponseCandidateResult({
  /// (Output)
  /// Additional results for the metric, as a JSON string.
  final pulumi.Input<String?>? additionalResults,

  /// (Output)
  /// The candidate that is being evaluated.
  final pulumi.Input<String?>? candidate,

  /// (Output)
  /// Error while evaluating the candidate for the metric.
  /// Structure is documented below.
  final pulumi.Input<
    List<AiEvaluationItemEvaluationResponseCandidateResultError>?
  >?
  errors,

  /// (Output)
  /// The explanation for the metric.
  final pulumi.Input<String?>? explanation,

  /// (Output)
  /// The metric that was evaluated.
  final pulumi.Input<String?>? metric,

  /// (Output)
  /// The rubric verdicts for the metric.
  /// Structure is documented below.
  final pulumi.Input<
    List<AiEvaluationItemEvaluationResponseCandidateResultRubricVerdict>?
  >?
  rubricVerdicts,

  /// (Output)
  /// The score for the metric.
  final pulumi.Input<double?>? score,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalResults': ?additionalResults,
      'candidate': ?candidate,
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiEvaluationItemEvaluationResponseCandidateResultError>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  AiEvaluationItemEvaluationResponseCandidateResultError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'explanation': ?explanation,
      'metric': ?metric,
      'rubricVerdicts':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AiEvaluationItemEvaluationResponseCandidateResultRubricVerdict
            >,
            List<Map<String, dynamic>>
          >(
            rubricVerdicts,
            (value) =>
                pulumi.Input.encodeList<
                  AiEvaluationItemEvaluationResponseCandidateResultRubricVerdict,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'score': ?score,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalResults: pulumi.decodeOptionalInput(
        map['additionalResults'],
        pulumi.decodeString,
      ),
      candidate: pulumi.decodeOptionalInput(
        map['candidate'],
        pulumi.decodeString,
      ),
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          AiEvaluationItemEvaluationResponseCandidateResultError.fromMap,
        ),
      ),
      explanation: pulumi.decodeOptionalInput(
        map['explanation'],
        pulumi.decodeString,
      ),
      metric: pulumi.decodeOptionalInput(map['metric'], pulumi.decodeString),
      rubricVerdicts: pulumi.decodeOptionalInput(
        map['rubricVerdicts'],
        (value) => pulumi.decodeObjectList(
          value,
          AiEvaluationItemEvaluationResponseCandidateResultRubricVerdict
              .fromMap,
        ),
      ),
      score: pulumi.decodeOptionalInput(map['score'], pulumi.decodeNumber),
    );
  }
}
