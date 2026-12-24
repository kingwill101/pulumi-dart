import 'package:pulumi/pulumi.dart' as pulumi;

/// Enumerates the possible value of keySource for Encryption
enum KeySource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMicrosoftKeyVault("Microsoft.KeyVault");

  static KeySource fromValue(String value) => switch (value) {
    "Microsoft.KeyVault" => .valueMicrosoftKeyVault,
    _ => throw ArgumentError('Unknown KeySource value: $value'),
  };
}
