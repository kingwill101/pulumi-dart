import 'package:pulumi/pulumi.dart' as pulumi;

/// The source type. Must be one of VsoGit, VsoTfvc, GitHub, case sensitive.
enum SourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  vsoGit("VsoGit"),
  vsoTfvc("VsoTfvc"),
  gitHub("GitHub");

  static SourceType fromValue(String value) => switch (value) {
    "VsoGit" => .vsoGit,
    "VsoTfvc" => .vsoTfvc,
    "GitHub" => .gitHub,
    _ => throw ArgumentError('Unknown SourceType value: $value'),
  };
}
