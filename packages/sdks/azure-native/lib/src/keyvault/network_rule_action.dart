import 'package:pulumi/pulumi.dart' as pulumi;

/// The default action when no rule from ipRules and from virtualNetworkRules match. This is only used after the bypass property has been evaluated.
enum NetworkRuleAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allow("Allow"),
  deny("Deny");

  static NetworkRuleAction fromValue(String value) => switch (value) {
    "Allow" => .allow,
    "Deny" => .deny,
    _ => throw ArgumentError('Unknown NetworkRuleAction value: $value'),
  };
}
