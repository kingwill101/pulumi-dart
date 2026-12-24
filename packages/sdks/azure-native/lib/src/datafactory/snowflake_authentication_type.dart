import 'package:pulumi/pulumi.dart' as pulumi;

/// The type used for authentication. Type: string.
enum SnowflakeAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic"),
  keyPair("KeyPair"),
  aADServicePrincipal("AADServicePrincipal");

  static SnowflakeAuthenticationType fromValue(String value) => switch (value) {
    "Basic" => .basic,
    "KeyPair" => .keyPair,
    "AADServicePrincipal" => .aADServicePrincipal,
    _ => throw ArgumentError(
      'Unknown SnowflakeAuthenticationType value: $value',
    ),
  };
}
