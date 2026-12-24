import 'package:pulumi/pulumi.dart' as pulumi;

/// The selected network policy provider.
enum NetworkPolicyProviderContainerV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  providerUnspecified("PROVIDER_UNSPECIFIED"),
  calico("CALICO");

  static NetworkPolicyProviderContainerV1beta1 fromValue(String value) =>
      switch (value) {
        "PROVIDER_UNSPECIFIED" => .providerUnspecified,
        "CALICO" => .calico,
        _ => throw ArgumentError(
          'Unknown NetworkPolicyProviderContainerV1beta1 value: $value',
        ),
      };
}
