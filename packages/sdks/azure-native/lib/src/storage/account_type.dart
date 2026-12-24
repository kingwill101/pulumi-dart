import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the Active Directory account type for Azure Storage.
enum AccountType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUser("User"),
  valueComputer("Computer");

  static AccountType fromValue(String value) => switch (value) {
    "User" => .valueUser,
    "Computer" => .valueComputer,
    _ => throw ArgumentError('Unknown AccountType value: $value'),
  };
}
