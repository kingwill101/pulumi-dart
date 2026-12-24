import 'package:pulumi/pulumi.dart' as pulumi;

/// The size of the hugepages to allocate.
enum HugepagesSize(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  value2M("2M"),
  value1G("1G");

  static HugepagesSize fromValue(String value) => switch (value) {
    "2M" => .value2M,
    "1G" => .value1G,
    _ => throw ArgumentError('Unknown HugepagesSize value: $value'),
  };
}
