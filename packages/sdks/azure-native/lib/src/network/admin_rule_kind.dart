import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether the rule is custom or default.
enum AdminRuleKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCustom("Custom"),
  valueDefault("Default");

  static AdminRuleKind fromValue(String value) => switch (value) {
    "Custom" => .valueCustom,
    "Default" => .valueDefault,
    _ => throw ArgumentError('Unknown AdminRuleKind value: $value'),
  };
}
