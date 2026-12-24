// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_evaluation_item_evaluation_response_candidate_result.dart';

class const AiEvaluationItemEvaluationResponse({
  /// (Output)
  /// The results for the metric.
  /// Structure is documented below.
  final pulumi.Input<List<AiEvaluationItemEvaluationResponseCandidateResult>?>?
  candidateResults,

  /// The request to evaluate.
  /// Exactly one of `evaluationRequest` or `gcsUri` can be set.
  /// Structure is documented below.
  final pulumi.Input<String?>? evaluationRequest,

  /// (Output)
  /// The evaluation run that was used to generate the result. Format:
  /// `projects/{project}/locations/{location}/evaluationRuns/{evaluation_run}`
  final pulumi.Input<String?>? evaluationRun,

  /// User-defined metadata for this evaluation item as a JSON string.
  final pulumi.Input<String?>? metadata,

  /// (Output)
  /// The metric that was evaluated.
  final pulumi.Input<String?>? metric,

  /// (Output)
  /// The request that was evaluated, as a JSON string.
  final pulumi.Input<String?>? request,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'candidateResults':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiEvaluationItemEvaluationResponseCandidateResult>,
            List<Map<String, dynamic>>
          >(
            candidateResults,
            (value) =>
                pulumi.Input.encodeList<
                  AiEvaluationItemEvaluationResponseCandidateResult,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'evaluationRequest': ?evaluationRequest,
      'evaluationRun': ?evaluationRun,
      'metadata': ?metadata,
      'metric': ?metric,
      'request': ?request,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      candidateResults: pulumi.decodeOptionalInput(
        map['candidateResults'],
        (value) => pulumi.decodeObjectList(
          value,
          AiEvaluationItemEvaluationResponseCandidateResult.fromMap,
        ),
      ),
      evaluationRequest: pulumi.decodeOptionalInput(
        map['evaluationRequest'],
        pulumi.decodeString,
      ),
      evaluationRun: pulumi.decodeOptionalInput(
        map['evaluationRun'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        pulumi.decodeString,
      ),
      metric: pulumi.decodeOptionalInput(map['metric'], pulumi.decodeString),
      request: pulumi.decodeOptionalInput(map['request'], pulumi.decodeString),
    );
  }
}
