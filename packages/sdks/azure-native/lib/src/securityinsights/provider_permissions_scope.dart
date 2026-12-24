import 'package:pulumi/pulumi.dart' as pulumi;

/// The scope on which the user should have permissions, in order to be able to create connections.
enum ProviderPermissionsScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSubscription("Subscription"),
  valueResourceGroup("ResourceGroup"),
  valueWorkspace("Workspace");

  static ProviderPermissionsScope fromValue(String value) => switch (value) {
    "Subscription" => .valueSubscription,
    "ResourceGroup" => .valueResourceGroup,
    "Workspace" => .valueWorkspace,
    _ => throw ArgumentError('Unknown ProviderPermissionsScope value: $value'),
  };
}
