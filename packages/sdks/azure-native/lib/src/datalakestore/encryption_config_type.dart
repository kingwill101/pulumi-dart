import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of encryption configuration being used. Currently the only supported types are 'UserManaged' and 'ServiceManaged'.
enum EncryptionConfigType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUserManaged("UserManaged"),
  valueServiceManaged("ServiceManaged");

  static EncryptionConfigType fromValue(String value) => switch (value) {
    "UserManaged" => .valueUserManaged,
    "ServiceManaged" => .valueServiceManaged,
    _ => throw ArgumentError('Unknown EncryptionConfigType value: $value'),
  };
}
