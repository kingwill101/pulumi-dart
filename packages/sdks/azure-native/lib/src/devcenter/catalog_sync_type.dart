import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the type of sync that is configured for the catalog.
enum CatalogSyncType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueManual("Manual"),
  valueScheduled("Scheduled");

  static CatalogSyncType fromValue(String value) => switch (value) {
    "Manual" => .valueManual,
    "Scheduled" => .valueScheduled,
    _ => throw ArgumentError('Unknown CatalogSyncType value: $value'),
  };
}
