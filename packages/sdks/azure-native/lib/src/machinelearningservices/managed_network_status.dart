import 'package:pulumi/pulumi.dart' as pulumi;

/// Status for the managed network of a machine learning workspace.
enum ManagedNetworkStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  inactive("Inactive"),
  active("Active");

  static ManagedNetworkStatus fromValue(String value) => switch (value) {
    "Inactive" => .inactive,
    "Active" => .active,
    _ => throw ArgumentError('Unknown ManagedNetworkStatus value: $value'),
  };
}
