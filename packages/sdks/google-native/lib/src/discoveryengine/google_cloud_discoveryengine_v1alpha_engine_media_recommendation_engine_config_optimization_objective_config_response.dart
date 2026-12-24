// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Custom threshold for `cvr` optimization_objective.
class const GoogleCloudDiscoveryengineV1alphaEngineMediaRecommendationEngineConfigOptimizationObjectiveConfigResponse({
  /// The name of the field to target. Currently supported values: `watch-percentage`, `watch-time`.
  required final pulumi.Input<String> targetField,

  /// The threshold to be applied to the target (e.g., 0.5).
  required final pulumi.Input<double> targetFieldValueFloat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetField': targetField,
      'targetFieldValueFloat': targetFieldValueFloat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetField: pulumi.decodeInput(map['targetField'], pulumi.decodeString),
      targetFieldValueFloat: pulumi.decodeInput(
        map['targetFieldValueFloat'],
        pulumi.decodeNumber,
      ),
    );
  }
}
