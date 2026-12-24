import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the version of the MongoDB account.
enum ServerVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  value32("3.2"),
  value36("3.6"),
  value40("4.0"),
  value42("4.2"),
  value50("5.0"),
  value60("6.0"),
  value70("7.0");

  static ServerVersion fromValue(String value) => switch (value) {
    "3.2" => .value32,
    "3.6" => .value36,
    "4.0" => .value40,
    "4.2" => .value42,
    "5.0" => .value50,
    "6.0" => .value60,
    "7.0" => .value70,
    _ => throw ArgumentError('Unknown ServerVersion value: $value'),
  };
}
