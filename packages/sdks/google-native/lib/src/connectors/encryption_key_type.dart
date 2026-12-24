import 'package:pulumi/pulumi.dart' as pulumi;

/// Type.
enum EncryptionKeyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  googleManaged("GOOGLE_MANAGED"),
  customerManaged("CUSTOMER_MANAGED");

  static EncryptionKeyType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "GOOGLE_MANAGED" => .googleManaged,
    "CUSTOMER_MANAGED" => .customerManaged,
    _ => throw ArgumentError('Unknown EncryptionKeyType value: $value'),
  };
}
