import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL server license.
enum SqlServerLicense(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  yes("Yes"),
  no("No");

  static SqlServerLicense fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "Yes" => .yes,
    "No" => .no,
    _ => throw ArgumentError('Unknown SqlServerLicense value: $value'),
  };
}
