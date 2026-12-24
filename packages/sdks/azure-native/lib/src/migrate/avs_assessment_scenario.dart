import 'package:pulumi/pulumi.dart' as pulumi;

/// AVS Assessment Scenario.
enum AvsAssessmentScenario(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  newAvsSddc("NewAvsSddc"),
  avsSddcExpansion("AvsSddcExpansion");

  static AvsAssessmentScenario fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "NewAvsSddc" => .newAvsSddc,
    "AvsSddcExpansion" => .avsSddcExpansion,
    _ => throw ArgumentError('Unknown AvsAssessmentScenario value: $value'),
  };
}
