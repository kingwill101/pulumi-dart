// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RecommendationEngineMediaRecommendationEngineConfigOptimizationObjectiveConfig({
  /// The name of the field to target. Currently supported values: `watch-percentage`, `watch-time`.
  final pulumi.Input<String?>? targetField,

  /// The threshold to be applied to the target (e.g., 0.5).
  final pulumi.Input<double?>? targetFieldValueFloat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetField': ?targetField,
      'targetFieldValueFloat': ?targetFieldValueFloat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetField: pulumi.decodeOptionalInput(
        map['targetField'],
        pulumi.decodeString,
      ),
      targetFieldValueFloat: pulumi.decodeOptionalInput(
        map['targetFieldValueFloat'],
        pulumi.decodeNumber,
      ),
    );
  }
}
