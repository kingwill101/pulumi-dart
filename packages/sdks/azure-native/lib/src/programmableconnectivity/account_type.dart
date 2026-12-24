import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the account the user has with the Operator's Network API infrastructure. AzureManaged | UserManaged.
enum AccountType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureManaged("AzureManaged"),
  userManaged("UserManaged");

  static AccountType fromValue(String value) => switch (value) {
    "AzureManaged" => .azureManaged,
    "UserManaged" => .userManaged,
    _ => throw ArgumentError('Unknown AccountType value: $value'),
  };
}
