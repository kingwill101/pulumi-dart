import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of the environment.
enum EnvironmentKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGen1("Gen1"),
  valueGen2("Gen2");

  static EnvironmentKind fromValue(String value) => switch (value) {
    "Gen1" => .valueGen1,
    "Gen2" => .valueGen2,
    _ => throw ArgumentError('Unknown EnvironmentKind value: $value'),
  };
}
