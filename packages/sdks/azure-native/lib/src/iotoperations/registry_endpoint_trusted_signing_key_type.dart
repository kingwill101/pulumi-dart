import 'package:pulumi/pulumi.dart' as pulumi;

/// The trust type for the registry endpoint.
enum RegistryEndpointTrustedSigningKeyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  secret("Secret"),
  configMap("ConfigMap");

  static RegistryEndpointTrustedSigningKeyType fromValue(String value) =>
      switch (value) {
        "Secret" => .secret,
        "ConfigMap" => .configMap,
        _ => throw ArgumentError(
          'Unknown RegistryEndpointTrustedSigningKeyType value: $value',
        ),
      };
}
