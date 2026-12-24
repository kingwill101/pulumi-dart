import 'package:pulumi/pulumi.dart' as pulumi;

/// Environment kind.
enum EnvironmentKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  development("development"),
  testing("testing"),
  staging("staging"),
  production("production");

  static EnvironmentKind fromValue(String value) => switch (value) {
    "development" => .development,
    "testing" => .testing,
    "staging" => .staging,
    "production" => .production,
    _ => throw ArgumentError('Unknown EnvironmentKind value: $value'),
  };
}
