import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the type of threshold criteria
enum CriterionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStaticThresholdCriterion("StaticThresholdCriterion"),
  valueDynamicThresholdCriterion("DynamicThresholdCriterion");

  static CriterionType fromValue(String value) => switch (value) {
    "StaticThresholdCriterion" => .valueStaticThresholdCriterion,
    "DynamicThresholdCriterion" => .valueDynamicThresholdCriterion,
    _ => throw ArgumentError('Unknown CriterionType value: $value'),
  };
}
