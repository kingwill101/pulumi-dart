import 'package:pulumi/pulumi.dart' as pulumi;

/// BuiltIn if the assessment based on built-in Azure Policy definition, Custom if the assessment based on custom Azure Policy definition
enum AssessmentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBuiltIn("BuiltIn"),
  valueCustomPolicy("CustomPolicy"),
  valueCustomerManaged("CustomerManaged");

  static AssessmentType fromValue(String value) => switch (value) {
    "BuiltIn" => .valueBuiltIn,
    "CustomPolicy" => .valueCustomPolicy,
    "CustomerManaged" => .valueCustomerManaged,
    _ => throw ArgumentError('Unknown AssessmentType value: $value'),
  };
}
