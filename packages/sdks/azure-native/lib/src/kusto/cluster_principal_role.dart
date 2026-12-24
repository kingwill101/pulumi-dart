import 'package:pulumi/pulumi.dart' as pulumi;

/// Cluster principal role.
enum ClusterPrincipalRole(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllDatabasesAdmin("AllDatabasesAdmin"),
  valueAllDatabasesViewer("AllDatabasesViewer"),
  valueAllDatabasesMonitor("AllDatabasesMonitor");

  static ClusterPrincipalRole fromValue(String value) => switch (value) {
    "AllDatabasesAdmin" => .valueAllDatabasesAdmin,
    "AllDatabasesViewer" => .valueAllDatabasesViewer,
    "AllDatabasesMonitor" => .valueAllDatabasesMonitor,
    _ => throw ArgumentError('Unknown ClusterPrincipalRole value: $value'),
  };
}
