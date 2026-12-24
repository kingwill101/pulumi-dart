import 'package:pulumi/pulumi.dart' as pulumi;

/// Encryption key type to be used for the encryption service. 'Account' key type implies that an account-scoped encryption key will be used. 'Service' key type implies that a default service key is used.
enum KeyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueService("Service"),
  valueAccount("Account");

  static KeyType fromValue(String value) => switch (value) {
    "Service" => .valueService,
    "Account" => .valueAccount,
    _ => throw ArgumentError('Unknown KeyType value: $value'),
  };
}
