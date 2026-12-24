import 'package:pulumi/pulumi.dart' as pulumi;

/// Assessment type of the assessment.
enum AssessmentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueMachineAssessment("MachineAssessment"),
  valueAvsAssessment("AvsAssessment"),
  valueSqlAssessment("SqlAssessment"),
  valueWebAppAssessment("WebAppAssessment");

  static AssessmentType fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "MachineAssessment" => .valueMachineAssessment,
    "AvsAssessment" => .valueAvsAssessment,
    "SqlAssessment" => .valueSqlAssessment,
    "WebAppAssessment" => .valueWebAppAssessment,
    _ => throw ArgumentError('Unknown AssessmentType value: $value'),
  };
}
