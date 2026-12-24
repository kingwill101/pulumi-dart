import 'package:pulumi/pulumi.dart' as pulumi;

/// This property allows you to specify whether the access control rules are in Audit mode, in Enforce mode or Disabled. Possible values are: 'Audit', 'Enforce' or 'Disabled'.
enum AccessControlRulesMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  audit("Audit"),
  enforce("Enforce"),
  disabled("Disabled");

  static AccessControlRulesMode fromValue(String value) => switch (value) {
    "Audit" => .audit,
    "Enforce" => .enforce,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown AccessControlRulesMode value: $value'),
  };
}
