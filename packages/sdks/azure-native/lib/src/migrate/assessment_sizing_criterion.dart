import 'package:pulumi/pulumi.dart' as pulumi;

/// Assessment sizing criterion.
enum AssessmentSizingCriterion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  performanceBased("PerformanceBased"),
  asOnPremises("AsOnPremises");

  static AssessmentSizingCriterion fromValue(String value) => switch (value) {
    "PerformanceBased" => .performanceBased,
    "AsOnPremises" => .asOnPremises,
    _ => throw ArgumentError('Unknown AssessmentSizingCriterion value: $value'),
  };
}
