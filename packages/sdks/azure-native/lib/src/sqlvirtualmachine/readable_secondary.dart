import 'package:pulumi/pulumi.dart' as pulumi;

/// Replica readable secondary mode in availability group.
enum ReadableSecondary(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  no("No"),
  all("All"),
  readOnly("Read_Only");

  static ReadableSecondary fromValue(String value) => switch (value) {
    "No" => .no,
    "All" => .all,
    "Read_Only" => .readOnly,
    _ => throw ArgumentError('Unknown ReadableSecondary value: $value'),
  };
}
