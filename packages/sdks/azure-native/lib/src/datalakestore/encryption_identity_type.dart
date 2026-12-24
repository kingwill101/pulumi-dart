import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of encryption being used. Currently the only supported type is 'SystemAssigned'.
enum EncryptionIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssigned("SystemAssigned");

  static EncryptionIdentityType fromValue(String value) => switch (value) {
    "SystemAssigned" => .valueSystemAssigned,
    _ => throw ArgumentError('Unknown EncryptionIdentityType value: $value'),
  };
}
