import 'package:pulumi/pulumi.dart' as pulumi;

/// Filter VMs by Any or All specified tags.
enum TagOperators(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  all("All"),
  any("Any");

  static TagOperators fromValue(String value) => switch (value) {
    "All" => .all,
    "Any" => .any,
    _ => throw ArgumentError('Unknown TagOperators value: $value'),
  };
}
