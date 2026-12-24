import 'package:pulumi/pulumi.dart' as pulumi;

/// Database principal role.
enum DatabasePrincipalRole(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAdmin("Admin"),
  valueIngestor("Ingestor"),
  valueMonitor("Monitor"),
  valueUser("User"),
  valueUnrestrictedViewer("UnrestrictedViewer"),
  valueViewer("Viewer");

  static DatabasePrincipalRole fromValue(String value) => switch (value) {
    "Admin" => .valueAdmin,
    "Ingestor" => .valueIngestor,
    "Monitor" => .valueMonitor,
    "User" => .valueUser,
    "UnrestrictedViewer" => .valueUnrestrictedViewer,
    "Viewer" => .valueViewer,
    _ => throw ArgumentError('Unknown DatabasePrincipalRole value: $value'),
  };
}
