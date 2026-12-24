import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of authentication to use when connecting to a target.
enum TargetAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aad("Aad"),
  sql("Sql");

  static TargetAuthenticationType fromValue(String value) => switch (value) {
    "Aad" => .aad,
    "Sql" => .sql,
    _ => throw ArgumentError('Unknown TargetAuthenticationType value: $value'),
  };
}
