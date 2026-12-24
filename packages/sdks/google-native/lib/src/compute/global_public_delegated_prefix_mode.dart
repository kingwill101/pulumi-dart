import 'package:pulumi/pulumi.dart' as pulumi;

/// The public delegated prefix mode for IPv6 only.
enum GlobalPublicDelegatedPrefixMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  delegation("DELEGATION"),
  externalIpv6ForwardingRuleCreation("EXTERNAL_IPV6_FORWARDING_RULE_CREATION");

  static GlobalPublicDelegatedPrefixMode fromValue(String value) =>
      switch (value) {
        "DELEGATION" => .delegation,
        "EXTERNAL_IPV6_FORWARDING_RULE_CREATION" =>
          .externalIpv6ForwardingRuleCreation,
        _ => throw ArgumentError(
          'Unknown GlobalPublicDelegatedPrefixMode value: $value',
        ),
      };
}
