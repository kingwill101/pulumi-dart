import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL Server version.
enum SqlServerLicenseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  enterprise("Enterprise"),
  standard("Standard");

  static SqlServerLicenseType fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "Enterprise" => .enterprise,
    "Standard" => .standard,
    _ => throw ArgumentError('Unknown SqlServerLicenseType value: $value'),
  };
}
