import 'package:pulumi/pulumi.dart' as pulumi;

/// If set to "False", it allows the descendants of this scope to override the pricing configuration set on this scope (allows setting inherited="False"). If set to "True", it prevents overrides and forces this pricing configuration on all the descendants of this scope. This field is only available for subscription-level pricing.
enum Enforce(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  false_("False"),
  true_("True");

  static Enforce fromValue(String value) => switch (value) {
    "False" => .false_,
    "True" => .true_,
    _ => throw ArgumentError('Unknown Enforce value: $value'),
  };
}
