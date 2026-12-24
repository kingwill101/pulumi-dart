import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of repository access credentials
enum RepositoryAccessKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  oAuth("OAuth"),
  pAT("PAT"),
  app("App");

  static RepositoryAccessKind fromValue(String value) => switch (value) {
    "OAuth" => .oAuth,
    "PAT" => .pAT,
    "App" => .app,
    _ => throw ArgumentError('Unknown RepositoryAccessKind value: $value'),
  };
}
