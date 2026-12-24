import 'package:pulumi/pulumi.dart' as pulumi;

/// Availability Zones
enum Zone(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  zone1("1"),
  zone2("2"),
  zone3("3");

  static Zone fromValue(String value) => switch (value) {
    "1" => .zone1,
    "2" => .zone2,
    "3" => .zone3,
    _ => throw ArgumentError('Unknown Zone value: $value'),
  };
}
