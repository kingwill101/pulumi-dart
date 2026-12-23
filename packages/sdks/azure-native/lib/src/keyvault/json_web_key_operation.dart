import 'package:pulumi/pulumi.dart' as pulumi;

/// The permitted JSON web key operations of the key. For more information, see JsonWebKeyOperation.
enum JsonWebKeyOperation implements pulumi.PulumiEnum<String> {
  encrypt("encrypt"),
  decrypt("decrypt"),
  sign("sign"),
  verify("verify"),
  wrapKey("wrapKey"),
  unwrapKey("unwrapKey"),
  import("import"),
  release("release");

  const JsonWebKeyOperation(this.wireValue);
  @override
  final String wireValue;

  static JsonWebKeyOperation fromValue(String value) {
    for (final item in JsonWebKeyOperation.values) {
      if (item.wireValue == value) {
        return item;
      }
    }
    throw ArgumentError('Unknown JsonWebKeyOperation value: $value');
  }
}
