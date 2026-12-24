import 'package:pulumi/pulumi.dart' as pulumi;

/// The Maps account key to use for signing. Picking `primaryKey` or `secondaryKey` will use the Maps account Shared Keys, and using `managedIdentity` will use the auto-renewed private key to sign the SAS.
enum SigningKey(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePrimaryKey("primaryKey"),
  valueSecondaryKey("secondaryKey"),
  valueManagedIdentity("managedIdentity");

  static SigningKey fromValue(String value) => switch (value) {
    "primaryKey" => .valuePrimaryKey,
    "secondaryKey" => .valueSecondaryKey,
    "managedIdentity" => .valueManagedIdentity,
    _ => throw ArgumentError('Unknown SigningKey value: $value'),
  };
}
