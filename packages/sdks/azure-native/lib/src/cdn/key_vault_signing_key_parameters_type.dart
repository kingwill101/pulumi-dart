import 'package:pulumi/pulumi.dart' as pulumi;

enum KeyVaultSigningKeyParametersType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  keyVaultSigningKeyParameters("KeyVaultSigningKeyParameters");

  static KeyVaultSigningKeyParametersType fromValue(String value) =>
      switch (value) {
        "KeyVaultSigningKeyParameters" => .keyVaultSigningKeyParameters,
        _ => throw ArgumentError(
          'Unknown KeyVaultSigningKeyParametersType value: $value',
        ),
      };
}
