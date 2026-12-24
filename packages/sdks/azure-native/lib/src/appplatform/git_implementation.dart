import 'package:pulumi/pulumi.dart' as pulumi;

/// Git libraries used to support various repository providers
enum GitImplementation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGoGit("go-git"),
  valueLibgit2("libgit2");

  static GitImplementation fromValue(String value) => switch (value) {
    "go-git" => .valueGoGit,
    "libgit2" => .valueLibgit2,
    _ => throw ArgumentError('Unknown GitImplementation value: $value'),
  };
}
