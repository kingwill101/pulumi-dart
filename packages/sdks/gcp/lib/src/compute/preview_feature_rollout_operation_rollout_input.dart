// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreviewFeatureRolloutOperationRolloutInput({
  /// Predefined rollout plans.
  /// Possible values are: `ROLLOUT_PLAN_FAST_ROLLOUT`.
  required final pulumi.Input<String> predefinedRolloutPlan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'predefinedRolloutPlan': predefinedRolloutPlan};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      predefinedRolloutPlan: pulumi.decodeInput(
        map['predefinedRolloutPlan'],
        pulumi.decodeString,
      ),
    );
  }
}
