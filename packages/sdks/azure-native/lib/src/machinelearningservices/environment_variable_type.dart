import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the Environment Variable. Possible values are: local - For local variable
enum EnvironmentVariableType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  local("local");

  static EnvironmentVariableType fromValue(String value) => switch (value) {
    "local" => .local,
    _ => throw ArgumentError('Unknown EnvironmentVariableType value: $value'),
  };
}
