import 'package:pulumi/pulumi.dart' as pulumi;

/// Pool Encryption Key Source.
enum ElasticPoolEncryptionKeySource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  netApp("NetApp"),
  keyVault("KeyVault");

  static ElasticPoolEncryptionKeySource fromValue(String value) =>
      switch (value) {
        "NetApp" => .netApp,
        "KeyVault" => .keyVault,
        _ => throw ArgumentError(
          'Unknown ElasticPoolEncryptionKeySource value: $value',
        ),
      };
}
