import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets user configurable setting to display the azure hybrid use benefit.
enum OsLicense(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  yes("Yes"),
  no("No");

  static OsLicense fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "Yes" => .yes,
    "No" => .no,
    _ => throw ArgumentError('Unknown OsLicense value: $value'),
  };
}
