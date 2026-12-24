import 'package:pulumi/pulumi.dart' as pulumi;

/// Differentiates between the type of script commands included - Database or Cluster. The default is Database.
enum ScriptLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDatabase("Database"),
  valueCluster("Cluster");

  static ScriptLevel fromValue(String value) => switch (value) {
    "Database" => .valueDatabase,
    "Cluster" => .valueCluster,
    _ => throw ArgumentError('Unknown ScriptLevel value: $value'),
  };
}
