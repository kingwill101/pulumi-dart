import 'package:pulumi/pulumi.dart' as pulumi;

/// Enumerates the possible value of keySource for Encryption
enum KeySource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMicrosoftCognitiveServices("Microsoft.CognitiveServices"),
  valueMicrosoftKeyVault("Microsoft.KeyVault");

  static KeySource fromValue(String value) => switch (value) {
    "Microsoft.CognitiveServices" => .valueMicrosoftCognitiveServices,
    "Microsoft.KeyVault" => .valueMicrosoftKeyVault,
    _ => throw ArgumentError('Unknown KeySource value: $value'),
  };
}
