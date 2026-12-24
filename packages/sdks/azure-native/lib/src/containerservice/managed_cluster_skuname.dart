import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of a managed cluster SKU.
enum ManagedClusterSKUName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBase("Base"),
  valueAutomatic("Automatic");

  static ManagedClusterSKUName fromValue(String value) => switch (value) {
    "Base" => .valueBase,
    "Automatic" => .valueAutomatic,
    _ => throw ArgumentError('Unknown ManagedClusterSKUName value: $value'),
  };
}
