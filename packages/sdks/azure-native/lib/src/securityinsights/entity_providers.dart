import 'package:pulumi/pulumi.dart' as pulumi;

/// The entity provider that is synced.
enum EntityProviders(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueActiveDirectory("ActiveDirectory"),
  valueAzureActiveDirectory("AzureActiveDirectory");

  static EntityProviders fromValue(String value) => switch (value) {
    "ActiveDirectory" => .valueActiveDirectory,
    "AzureActiveDirectory" => .valueAzureActiveDirectory,
    _ => throw ArgumentError('Unknown EntityProviders value: $value'),
  };
}
