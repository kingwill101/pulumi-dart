import 'package:pulumi/pulumi.dart' as pulumi;

/// The selected network policy provider.
enum NetworkPolicyProvider(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  providerUnspecified("PROVIDER_UNSPECIFIED"),
  calico("CALICO");

  static NetworkPolicyProvider fromValue(String value) => switch (value) {
    "PROVIDER_UNSPECIFIED" => .providerUnspecified,
    "CALICO" => .calico,
    _ => throw ArgumentError('Unknown NetworkPolicyProvider value: $value'),
  };
}
