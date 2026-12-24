import 'package:pulumi/pulumi.dart' as pulumi;

/// The pool management type of the session pool.
enum PoolManagementType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueManual("Manual"),
  valueDynamic("Dynamic");

  static PoolManagementType fromValue(String value) => switch (value) {
    "Manual" => .valueManual,
    "Dynamic" => .valueDynamic,
    _ => throw ArgumentError('Unknown PoolManagementType value: $value'),
  };
}
