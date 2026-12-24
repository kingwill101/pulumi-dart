import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication mode which determines the source registry login scope. The credentials for the source registry
/// will be generated using the given scope. These credentials will be used to login to
/// the source registry during the run.
enum SourceRegistryLoginMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueDefault("Default");

  static SourceRegistryLoginMode fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Default" => .valueDefault,
    _ => throw ArgumentError('Unknown SourceRegistryLoginMode value: $value'),
  };
}
