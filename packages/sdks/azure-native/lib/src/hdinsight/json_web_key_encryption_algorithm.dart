import 'package:pulumi/pulumi.dart' as pulumi;

/// Algorithm identifier for encryption, default RSA-OAEP.
enum JsonWebKeyEncryptionAlgorithm(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRSAOAEP("RSA-OAEP"),
  valueRSAOAEP256("RSA-OAEP-256"),
  valueRSA15("RSA1_5");

  static JsonWebKeyEncryptionAlgorithm fromValue(String value) =>
      switch (value) {
        "RSA-OAEP" => .valueRSAOAEP,
        "RSA-OAEP-256" => .valueRSAOAEP256,
        "RSA1_5" => .valueRSA15,
        _ => throw ArgumentError(
          'Unknown JsonWebKeyEncryptionAlgorithm value: $value',
        ),
      };
}
