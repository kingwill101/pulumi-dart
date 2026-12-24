// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreOnlineEvaluationConfigEvaluator({
  /// Unique identifier of the evaluator. Can reference builtin evaluators (e.g., `Builtin.Helpfulness`, `Builtin.GoalSuccessRate`) or custom evaluator IDs.
  required final pulumi.Input<String> evaluatorId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'evaluatorId': evaluatorId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evaluatorId: pulumi.decodeInput(map['evaluatorId'], pulumi.decodeString),
    );
  }
}
