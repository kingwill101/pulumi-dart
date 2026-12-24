import 'package:pulumi/pulumi.dart' as pulumi;

/// The evaluator type of the policy (i.e. AllowedValuesPolicy, MaxValuePolicy).
enum PolicyEvaluatorType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allowedValuesPolicy("AllowedValuesPolicy"),
  maxValuePolicy("MaxValuePolicy");

  static PolicyEvaluatorType fromValue(String value) => switch (value) {
    "AllowedValuesPolicy" => .allowedValuesPolicy,
    "MaxValuePolicy" => .maxValuePolicy,
    _ => throw ArgumentError('Unknown PolicyEvaluatorType value: $value'),
  };
}
