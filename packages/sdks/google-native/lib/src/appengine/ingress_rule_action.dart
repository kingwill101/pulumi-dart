import 'package:pulumi/pulumi.dart' as pulumi;

/// The action to take on matched requests.
enum IngressRuleAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unspecifiedAction("UNSPECIFIED_ACTION"),
  allow("ALLOW"),
  deny("DENY");

  static IngressRuleAction fromValue(String value) => switch (value) {
    "UNSPECIFIED_ACTION" => .unspecifiedAction,
    "ALLOW" => .allow,
    "DENY" => .deny,
    _ => throw ArgumentError('Unknown IngressRuleAction value: $value'),
  };
}
