import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates if the search service has an upgrade available.
enum UpgradeAvailable(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notAvailable("notAvailable"),
  available("available");

  static UpgradeAvailable fromValue(String value) => switch (value) {
    "notAvailable" => .notAvailable,
    "available" => .available,
    _ => throw ArgumentError('Unknown UpgradeAvailable value: $value'),
  };
}
