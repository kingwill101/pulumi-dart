import 'package:pulumi/pulumi.dart' as pulumi;

/// The access rights to be granted to the user when provisioning an environment
enum EnvironmentPermission(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  reader("Reader"),
  contributor("Contributor");

  static EnvironmentPermission fromValue(String value) => switch (value) {
    "Reader" => .reader,
    "Contributor" => .contributor,
    _ => throw ArgumentError('Unknown EnvironmentPermission value: $value'),
  };
}
