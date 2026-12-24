import 'package:pulumi/pulumi.dart' as pulumi;

/// Access allowed by this rule.
enum NfsAccessRuleAccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNo("no"),
  valueRo("ro"),
  valueRw("rw");

  static NfsAccessRuleAccess fromValue(String value) => switch (value) {
    "no" => .valueNo,
    "ro" => .valueRo,
    "rw" => .valueRw,
    _ => throw ArgumentError('Unknown NfsAccessRuleAccess value: $value'),
  };
}
