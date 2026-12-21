import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the key. For valid values, see JsonWebKeyType.
enum JsonWebKeyType implements pulumi.PulumiEnum<String> {
  eC("EC"),
  eCHSM("EC-HSM"),
  rSA("RSA"),
  rSAHSM("RSA-HSM");

  const JsonWebKeyType(this.wireValue);
  @override
  final String wireValue;

  static JsonWebKeyType fromValue(String value) {
    for (final item in JsonWebKeyType.values) {
      if (item.wireValue == value) {
        return item;
      }
    }
    throw ArgumentError('Unknown JsonWebKeyType value: $value');
  }
}
