import 'package:pulumi/pulumi.dart' as pulumi;

/// The public delegated prefix mode for IPv6 only.
enum PublicDelegatedPrefixMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  delegation("DELEGATION"),
  externalIpv6ForwardingRuleCreation("EXTERNAL_IPV6_FORWARDING_RULE_CREATION");

  static PublicDelegatedPrefixMode fromValue(String value) => switch (value) {
    "DELEGATION" => .delegation,
    "EXTERNAL_IPV6_FORWARDING_RULE_CREATION" =>
      .externalIpv6ForwardingRuleCreation,
    _ => throw ArgumentError('Unknown PublicDelegatedPrefixMode value: $value'),
  };
}
