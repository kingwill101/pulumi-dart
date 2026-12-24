import 'package:pulumi/pulumi.dart' as pulumi;

/// The action that the external access rule performs.
enum ExternalAccessRuleAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  actionUnspecified("ACTION_UNSPECIFIED"),
  allow("ALLOW"),
  deny("DENY");

  static ExternalAccessRuleAction fromValue(String value) => switch (value) {
    "ACTION_UNSPECIFIED" => .actionUnspecified,
    "ALLOW" => .allow,
    "DENY" => .deny,
    _ => throw ArgumentError('Unknown ExternalAccessRuleAction value: $value'),
  };
}
