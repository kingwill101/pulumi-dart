import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the forwarding rule type. For more information about forwarding rules, refer to Forwarding rule concepts.
enum ForwardingRuleLoadBalancingSchemeComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  external("EXTERNAL"),
  externalManaged("EXTERNAL_MANAGED"),
  internal("INTERNAL"),
  internalManaged("INTERNAL_MANAGED"),
  internalSelfManaged("INTERNAL_SELF_MANAGED"),
  invalid("INVALID");

  static ForwardingRuleLoadBalancingSchemeComputeBeta fromValue(String value) =>
      switch (value) {
        "EXTERNAL" => .external,
        "EXTERNAL_MANAGED" => .externalManaged,
        "INTERNAL" => .internal,
        "INTERNAL_MANAGED" => .internalManaged,
        "INTERNAL_SELF_MANAGED" => .internalSelfManaged,
        "INVALID" => .invalid,
        _ => throw ArgumentError(
          'Unknown ForwardingRuleLoadBalancingSchemeComputeBeta value: $value',
        ),
      };
}
