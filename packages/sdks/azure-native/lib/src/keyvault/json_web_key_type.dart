import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the key. For valid values, see JsonWebKeyType.
enum JsonWebKeyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eC("EC"),
  eCHSM("EC-HSM"),
  rSA("RSA"),
  rSAHSM("RSA-HSM");

  static JsonWebKeyType fromValue(String value) => switch (value) {
    "EC" => .eC,
    "EC-HSM" => .eCHSM,
    "RSA" => .rSA,
    "RSA-HSM" => .rSAHSM,
    _ => throw ArgumentError('Unknown JsonWebKeyType value: $value'),
  };
}
