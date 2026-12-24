import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether project catalogs associated with projects in this dev center can be configured to sync catalog items.
enum CatalogItemSyncEnableStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static CatalogItemSyncEnableStatus fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError(
      'Unknown CatalogItemSyncEnableStatus value: $value',
    ),
  };
}
