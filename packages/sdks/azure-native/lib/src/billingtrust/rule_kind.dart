import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of rule to initialize
enum RuleKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eduQualification("eduQualification"),
  businessVerification("businessVerification");

  static RuleKind fromValue(String value) => switch (value) {
    "eduQualification" => .eduQualification,
    "businessVerification" => .businessVerification,
    _ => throw ArgumentError('Unknown RuleKind value: $value'),
  };
}
