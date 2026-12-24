// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_definition_retry_strategy_evaluate_on_exit.dart';

class const GetJobDefinitionRetryStrategy({
  /// Number of times to move a job to the RUNNABLE status.
  required final pulumi.Input<int> attempts,

  /// Conditions where jobs are retried or failed. See `evaluateOnExit` below.
  required final pulumi.Input<List<GetJobDefinitionRetryStrategyEvaluateOnExit>>
  evaluateOnExits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attempts': attempts,
      'evaluateOnExits':
          pulumi.Input.mapInputValue<
            List<GetJobDefinitionRetryStrategyEvaluateOnExit>,
            List<Map<String, dynamic>>
          >(
            evaluateOnExits,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionRetryStrategyEvaluateOnExit,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attempts: pulumi.decodeInput(map['attempts'], pulumi.decodeInt),
      evaluateOnExits: pulumi.decodeInput(
        map['evaluateOnExits'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionRetryStrategyEvaluateOnExit.fromMap,
        ),
      ),
    );
  }
}
