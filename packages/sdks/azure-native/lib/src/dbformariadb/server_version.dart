import 'package:pulumi/pulumi.dart' as pulumi;

/// Server version.
enum ServerVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  value102("10.2"),
  value103("10.3");

  static ServerVersion fromValue(String value) => switch (value) {
    "10.2" => .value102,
    "10.3" => .value103,
    _ => throw ArgumentError('Unknown ServerVersion value: $value'),
  };
}
