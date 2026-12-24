import 'package:pulumi/pulumi.dart' as pulumi;

/// User configurable setting that describes the status of the assessment.
enum AssessmentStage(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInProgress("InProgress"),
  valueUnderReview("UnderReview"),
  valueApproved("Approved");

  static AssessmentStage fromValue(String value) => switch (value) {
    "InProgress" => .valueInProgress,
    "UnderReview" => .valueUnderReview,
    "Approved" => .valueApproved,
    _ => throw ArgumentError('Unknown AssessmentStage value: $value'),
  };
}
