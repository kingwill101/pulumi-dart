import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether the rule is custom or default.
enum UserRuleKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCustom("Custom"),
  valueDefault("Default");

  static UserRuleKind fromValue(String value) => switch (value) {
    "Custom" => .valueCustom,
    "Default" => .valueDefault,
    _ => throw ArgumentError('Unknown UserRuleKind value: $value'),
  };
}
