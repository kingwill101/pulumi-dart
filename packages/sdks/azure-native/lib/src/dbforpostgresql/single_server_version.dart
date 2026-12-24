import 'package:pulumi/pulumi.dart' as pulumi;

/// Server version.
enum SingleServerVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  value95("9.5"),
  value96("9.6"),
  value10("10"),
  value100("10.0"),
  value102("10.2"),
  value11("11");

  static SingleServerVersion fromValue(String value) => switch (value) {
    "9.5" => .value95,
    "9.6" => .value96,
    "10" => .value10,
    "10.0" => .value100,
    "10.2" => .value102,
    "11" => .value11,
    _ => throw ArgumentError('Unknown SingleServerVersion value: $value'),
  };
}
