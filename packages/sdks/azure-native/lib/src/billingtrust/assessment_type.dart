import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the assessment template whose rules will be evaluated (e.g. 'Edu'). Immutable after creation.
enum AssessmentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  edu("Edu"),
  businessVerification("BusinessVerification"),
  payeeEnrollment("PayeeEnrollment"),
  payeeProfile("PayeeProfile");

  static AssessmentType fromValue(String value) => switch (value) {
    "Edu" => .edu,
    "BusinessVerification" => .businessVerification,
    "PayeeEnrollment" => .payeeEnrollment,
    "PayeeProfile" => .payeeProfile,
    _ => throw ArgumentError('Unknown AssessmentType value: $value'),
  };
}
