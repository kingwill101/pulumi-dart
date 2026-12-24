import 'package:pulumi/pulumi.dart' as pulumi;

/// The action to take on matched requests.
enum IngressRuleActionAppengineV1beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unspecifiedAction("UNSPECIFIED_ACTION"),
  allow("ALLOW"),
  deny("DENY");

  static IngressRuleActionAppengineV1beta fromValue(String value) =>
      switch (value) {
        "UNSPECIFIED_ACTION" => .unspecifiedAction,
        "ALLOW" => .allow,
        "DENY" => .deny,
        _ => throw ArgumentError(
          'Unknown IngressRuleActionAppengineV1beta value: $value',
        ),
      };
}
