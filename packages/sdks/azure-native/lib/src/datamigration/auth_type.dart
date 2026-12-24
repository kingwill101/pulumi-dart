import 'package:pulumi/pulumi.dart' as pulumi;

/// Authentication type used for accessing Azure Blob Storage.
enum AuthType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAccountKey("AccountKey"),
  valueManagedIdentity("ManagedIdentity");

  static AuthType fromValue(String value) => switch (value) {
    "AccountKey" => .valueAccountKey,
    "ManagedIdentity" => .valueManagedIdentity,
    _ => throw ArgumentError('Unknown AuthType value: $value'),
  };
}
