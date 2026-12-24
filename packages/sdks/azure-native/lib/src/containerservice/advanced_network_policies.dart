import 'package:pulumi/pulumi.dart' as pulumi;

/// Enable advanced network policies. This allows users to configure Layer 7 network policies (FQDN, HTTP, Kafka). Policies themselves must be configured via the Cilium Network Policy resources, see https://docs.cilium.io/en/latest/security/policy/index.html. This can be enabled only on cilium-based clusters. If not specified, the default value is FQDN if security.enabled is set to true.
enum AdvancedNetworkPolicies(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueL7("L7"),
  valueFQDN("FQDN"),
  valueNone("None");

  static AdvancedNetworkPolicies fromValue(String value) => switch (value) {
    "L7" => .valueL7,
    "FQDN" => .valueFQDN,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown AdvancedNetworkPolicies value: $value'),
  };
}
