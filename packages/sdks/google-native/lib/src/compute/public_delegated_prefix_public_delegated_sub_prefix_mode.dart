import 'package:pulumi/pulumi.dart' as pulumi;

/// The PublicDelegatedSubPrefix mode for IPv6 only.
enum PublicDelegatedPrefixPublicDelegatedSubPrefixMode(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  delegation("DELEGATION"),
  externalIpv6ForwardingRuleCreation("EXTERNAL_IPV6_FORWARDING_RULE_CREATION");

  static PublicDelegatedPrefixPublicDelegatedSubPrefixMode fromValue(
    String value,
  ) => switch (value) {
    "DELEGATION" => .delegation,
    "EXTERNAL_IPV6_FORWARDING_RULE_CREATION" =>
      .externalIpv6ForwardingRuleCreation,
    _ => throw ArgumentError(
      'Unknown PublicDelegatedPrefixPublicDelegatedSubPrefixMode value: $value',
    ),
  };
}
